"""Prepare a pinned SC220 installer payload and exact source bundle."""
import hashlib, json, shutil, subprocess, zipfile, urllib.request
from pathlib import Path
from archive_source import archive
from stage_sc220_sibling_vst3 import check_manifest, download_verified, stage_from_verified_zip

HERE = Path(__file__).resolve().parent
ROOT = Path.cwd()
PAYLOAD = ROOT / "payload"
DIST = ROOT / "dist"
HOST = "e6a864c0287239e6149f90f31b2f074776762c63"
HOST_TAG = "v0.1.3-foss-rc.1"
HOST_FILES = {"SC220-Live-host-QA.zip":"e3da989667e3c4be9411555aa8c525308ec4c949d2b49f51f3064493ef4d9216","SC220-source.zip":"01a3beff3c384c0e81e159f8ffec9e44b3c8750e18ba3b5c0bf512728e3a5787","JUCE-source.zip":"70acb97504c61188aa47a90821ecad2996d6e92674d945b92647d2fa512b6de4","SOURCE-INFO.json":"0228e728cfe137c194b2c378528a7228beb40832bd45e40687e8562a6fefefa2","SC220-host-receipt.json":"3f52a03973e6bca06cc018e90dfa204e210775fca21089e70f732ae8cbc06d3a"}
def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()
def fetch(url, path, sha):
    with urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent":"SC220-FOSS-installer"}), timeout=120) as f, path.open("wb") as out:
        shutil.copyfileobj(f, out)
    if digest(path) != sha:
        raise ValueError("Hash mismatch: " + path.name)
def run(*args):
    subprocess.run(args, check=True)
def checkout(repo, sha, path):
    run("git", "init", str(path))
    run("git", "-C", str(path), "fetch", "--depth=1", "https://github.com/"+repo+".git", sha)
    run("git", "-C", str(path), "checkout", "--detach", "FETCH_HEAD")
    if subprocess.check_output(["git","-C",str(path),"rev-parse","HEAD"],text=True).strip()!=sha:
        raise ValueError("Wrong source revision")
def main():
    DIST.mkdir()
    PAYLOAD.mkdir()
    legal = PAYLOAD / "Legal"
    legal.mkdir()
    work = ROOT / "release-work"
    work.mkdir()
    for name, sha in HOST_FILES.items():
        fetch(f"https://github.com/masarray/sc220-live/releases/download/{HOST_TAG}/{name}", DIST/name, sha)
    with zipfile.ZipFile(DIST/"SC220-Live-host-QA.zip") as z:
        if z.testzip() is not None:
            raise ValueError("Host archive invalid")
        for n in z.namelist():
            if n == "SC220 Live.exe":
                (PAYLOAD/n).write_bytes(z.read(n))
            elif n in ("LICENSE","COPYRIGHT.md","THIRD_PARTY_NOTICES.md","FOSS-PROVENANCE.md","RELEASE-CANDIDATE.md","HARDWARE-TEST.md") or n.startswith("LICENSES/"):
                dest=legal/n
                dest.parent.mkdir(parents=True,exist_ok=True)
                dest.write_bytes(z.read(n))
    items=check_manifest(json.loads((HERE/"sibling-vst3-manifest.json").read_text()))
    sources={}
    for item in items:
        name=item["name"]
        binary=work/item["asset"]
        download_verified(item,binary)
        stage_from_verified_zip(item,binary,PAYLOAD/"Plugins")
        src=work/name
        checkout(item["repo"],item["source_commit"],src)
        license_bytes=(src/"LICENSE").read_bytes()
        if b"GNU AFFERO GENERAL PUBLIC LICENSE" not in license_bytes:
            raise ValueError("Unexpected sibling license: "+name)
        (legal/(name+"-LICENSE.txt")).write_bytes(license_bytes)
        sources[name]=archive(src,item["source_commit"],DIST/(name+"-source.zip"))
    for sha in sorted({i["juce_commit"] for i in items}):
        path=work/("JUCE-"+sha[:8])
        checkout("juce-framework/JUCE",sha,path)
        sources["JUCE-"+sha[:8]]=archive(path,sha,DIST/("JUCE-"+sha[:8]+"-source.zip"))
    (PAYLOAD/"Plugins/SIBLING-PROVENANCE.json").write_text(json.dumps({"schema":1,"plugins":items},indent=2))
    info={"host_commit":HOST,"host_zip_sha256":HOST_FILES["SC220-Live-host-QA.zip"],"siblings":items,"corresponding_source":sources,"owner_reported_physical_host_test":True,"installer_physical_test":False}
    (PAYLOAD/"SOURCE-INFO.json").write_text(json.dumps(info,indent=2))
    (DIST/"INSTALLER-SOURCE-INFO.json").write_text(json.dumps(info,indent=2))
    checkout("masarray/sc220-live",HOST,ROOT/"source")
    print("PASS: host, 3 pinned sibling binaries and exact corresponding sources")
if __name__=="__main__":
    main()
