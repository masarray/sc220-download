$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2.0
$here = (Resolve-Path installer-foss).Path
$root = (Get-Location).Path
function Check-Native($label) { if ($LASTEXITCODE -ne 0) { throw "$label failed: $LASTEXITCODE" } }
function Get-Lock($name) {
  $values=@{}
  Get-Content "$here/$name" | ForEach-Object { if ($_ -match '^([^=]+)=(.*)$') { $values[$Matches[1]]=$Matches[2] } }
  return $values
}
function Download-Locked($lock, $path) {
  Invoke-WebRequest -Uri $lock.source -OutFile $path -MaximumRedirection 5
  if ((Get-FileHash $path -Algorithm SHA256).Hash.ToLowerInvariant() -cne $lock.package_sha256) { throw "Package hash mismatch: $path" }
}
$vc=Get-Lock 'VC_REDIST_AUTHORITY.lock'
$vb=Get-Lock 'VB_CABLE_AUTHORITY.lock'
Download-Locked $vc "$root/release-work/VC_redist.x64.exe"
$sig=Get-AuthenticodeSignature "$root/release-work/VC_redist.x64.exe"
if ($sig.Status -ne 'Valid' -or $sig.SignerCertificate.Subject -notlike '*Microsoft Corporation*') { throw 'VC signature mismatch' }
Download-Locked $vb "$root/release-work/VBCABLE_Driver_Pack45.zip"
Expand-Archive "$root/release-work/VBCABLE_Driver_Pack45.zip" "$root/release-work/vbcable"
$setup=@(Get-ChildItem "$root/release-work/vbcable" -Recurse -File -Filter VBCABLE_Setup_x64.exe)
if ($setup.Count -ne 1) { throw 'Missing unique VB-CABLE setup' }
$vbDir=$setup[0].Directory.FullName
if ((Get-FileHash $setup[0].FullName -Algorithm SHA256).Hash.ToLowerInvariant() -cne $vb.setup_sha256) { throw 'VB-CABLE setup digest mismatch' }
$sig=Get-AuthenticodeSignature $setup[0].FullName
if ($sig.Status -ne 'Valid' -or $sig.SignerCertificate.Thumbprint -cne $vb.certificate_thumbprint) { throw 'VB-CABLE signature mismatch' }
$cats=@(Get-ChildItem $vbDir -Recurse -File -Filter '*.cat')
if ($cats.Count -ne [int]$vb.catalogues_valid) { throw 'VB-CABLE catalogue count mismatch' }
foreach($cat in $cats) { if ((Get-AuthenticodeSignature $cat.FullName).Status -ne 'Valid') { throw "Invalid catalogue $($cat.Name)" } }
# Build only the independent smoke target; the physically tested host EXE is never rebuilt.
cmake -S source -B smoke-build -G 'Visual Studio 17 2022' -A x64 "-DSC220_BUILD_COMMIT=e6a864c0287239e6149f90f31b2f074776762c63"
Check-Native 'configure'
cmake --build smoke-build --config Release --target SC220BundledVstSmoke --parallel 3
Check-Native 'VST3 smoke build'
$smoke=@(Get-ChildItem smoke-build/SC220BundledVstSmoke_artefacts -Recurse -File -Filter '*.exe' | Where-Object FullName -Match '\\Release\\')
if ($smoke.Count -ne 1) { throw 'Missing unique smoke executable' }
foreach ($name in @('ArSonEQ','ArSonComp','ArSonVerb')) { & $smoke[0].FullName --generic "$root/payload/Plugins/$name.vst3"; Check-Native "host smoke $name" }
$compiler=Join-Path ${env:ProgramFiles(x86)} 'Inno Setup 6/ISCC.exe'
if (!(Test-Path $compiler)) { choco install innosetup --version=6.7.1 -y --no-progress; Check-Native 'Install Inno Setup' }
if (!(Test-Path $compiler)) { throw 'Missing Inno compiler' }
$defines=@{ AppVersion='0.1.3'; AppExeSource="$root/payload/SC220 Live.exe"; EulaSource="$root/payload/Legal/LICENSE"; ThirdPartySource="$root/payload/Legal/THIRD_PARTY_NOTICES.md"; VBNoticeSource="$here/VB_AUDIO_NOTICE.txt"; VBPackageSource=$vbDir; VCRedistSource="$root/release-work/VC_redist.x64.exe"; PrerequisiteProbeSource="$here/SC220PrerequisiteProbe.ps1"; OutputDir="$root/dist"; PayloadDir="$root/payload" }
$prefix=($defines.GetEnumerator() | Sort-Object Name | ForEach-Object { '#define '+$_.Key+' "'+$_.Value+'"' }) -join "`n"
$generated="$root/release-work/SC220Live.generated.iss"
($prefix+"`n"+(Get-Content "$here/SC220Live.iss" -Raw)) | Set-Content -Encoding utf8 $generated
& $compiler $generated
Check-Native 'Inno compiler'
$installer="$root/dist/SC220-Live-v0.1.3-Setup-win-x64.exe"
$testDir=Join-Path $env:RUNNER_TEMP 'SC220-FOSS-install-test'
$p=Start-Process $installer -ArgumentList @('/VERYSILENT','/SUPPRESSMSGBOXES','/NORESTART','/TASKS=""',('/DIR="'+$testDir+'"'),('/LOG="'+$root+'/release-work/setup.log"')) -Wait -PassThru
if ($p.ExitCode -ne 0) { throw "Installer test exit $($p.ExitCode)" }
foreach ($f in Get-ChildItem "$root/payload" -Recurse -File) {
  $relative=$f.FullName.Substring(("$root/payload").Length+1)
  $installed=Join-Path $testDir $relative
  if (!(Test-Path $installed -PathType Leaf) -or (Get-FileHash $f.FullName).Hash -ne (Get-FileHash $installed).Hash) { throw "Installed payload mismatch: $relative" }
}
foreach ($name in @('ArSonEQ','ArSonComp','ArSonVerb')) { & $smoke[0].FullName --generic "$testDir/Plugins/$name.vst3"; Check-Native "installed host smoke $name" }
$uninstaller=Get-ChildItem $testDir -File -Filter 'unins*.exe' | Select-Object -First 1
if (!$uninstaller) { throw 'Uninstaller missing' }
$p=Start-Process $uninstaller.FullName -ArgumentList '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART' -Wait -PassThru
if ($p.ExitCode -ne 0 -or (Test-Path "$testDir/SC220 Live.exe")) { throw 'Uninstall smoke failed' }
$hash=(Get-FileHash $installer -Algorithm SHA256).Hash.ToLowerInvariant()
Set-Content "$installer.sha256" "$hash  SC220-Live-v0.1.3-Setup-win-x64.exe" -Encoding ascii
$info=Get-Content dist/INSTALLER-SOURCE-INFO.json -Raw | ConvertFrom-Json
[ordered]@{version='0.1.3';source_commit='e6a864c0287239e6149f90f31b2f074776762c63';installer_sha256=$hash;smart_installer=$true;vc_runtime_bundled=$true;vb_cable_optional=$true;plugin_host_smoke=$true;installed_payload_hashes=$true;uninstall_smoke=$true;driver_install_test=$false;physical_installer_test=$false;source_info=$info} | ConvertTo-Json -Depth 12 | Set-Content dist/SC220-Live-v0.1.3-Setup-win-x64.manifest.json -Encoding utf8
Write-Host "PASS: installer, exact installed payload, all three VST3s and uninstall; SHA256 $hash"
