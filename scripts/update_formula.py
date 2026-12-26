"""Verify WhyChanged release archives and update their Homebrew formula."""

import argparse
import hashlib
import json
from pathlib import Path
import re
from urllib.request import Request, urlopen

REPOSITORY = "TigerWorksOSS/whychanged"
RELEASES = f"https://api.github.com/repos/{REPOSITORY}/releases"
DOWNLOADS = f"https://github.com/{REPOSITORY}/releases/download"
FORMULA = Path(__file__).resolve().parents[1] / "Formula" / "whychanged.rb"
VERSION = r"(?:0|[1-9][0-9]*)(?:\.(?:0|[1-9][0-9]*)){2}"
ARCHIVES = {
    f"whychanged-{target}.tar.gz"
    for target in (
        "aarch64-apple-darwin",
        "x86_64-apple-darwin",
        "aarch64-unknown-linux-gnu",
        "x86_64-unknown-linux-gnu",
    )
}
FORMULA_ASSET = re.compile(
    rf'( +)url "{re.escape(DOWNLOADS)}/v({VERSION})/(whychanged-[\w-]+\.tar\.gz)"\n'
    r'\1sha256 "([a-f0-9]{64})"'
)


def fetch(url):
    return urlopen(Request(url, headers={"User-Agent": "TigerWorksOSS-homebrew-tap"}), timeout=60)


def verified_digest(assets, version, archive):
    url = f"{DOWNLOADS}/v{version}/{archive}"
    if assets.get(archive) != url or assets.get(f"{archive}.sha256") != f"{url}.sha256":
        raise ValueError(f"Missing expected release archive or checksum for {archive}")
    with fetch(f"{url}.sha256") as response:
        checksum = response.read().decode("ascii").strip()
    match = re.fullmatch(r"([a-fA-F0-9]{64})[ \t]+\*?" + re.escape(archive), checksum)
    if not match:
        raise ValueError(f"Invalid published checksum for {archive}")
    with fetch(url) as response:
        digest = hashlib.sha256()
        for chunk in iter(lambda: response.read(1024 * 1024), b""):
            digest.update(chunk)
    if digest.hexdigest() != match[1].lower():
        raise ValueError(f"SHA-256 mismatch for {archive}")
    print(f"Verified {archive} for v{version}")
    return digest.hexdigest()


def updated_formula(formula, check):
    entries = FORMULA_ASSET.findall(formula)
    versions = {version for _, version, _, _ in entries}
    if len(versions) != 1 or len(entries) != len(ARCHIVES) or {
        archive for _, _, archive, _ in entries
    } != ARCHIVES:
        raise ValueError("Expected one formula version and four distinct WhyChanged archives")
    current = versions.pop()
    endpoint = f"tags/v{current}" if check else "latest"
    with fetch(f"{RELEASES}/{endpoint}") as response:
        release = json.load(response)
    tag = release["tag_name"]
    if release["draft"] or release["prerelease"] or not re.fullmatch(rf"v{VERSION}", tag):
        raise ValueError("Expected a published stable WhyChanged release")
    version = tag[1:]
    if check and version != current:
        raise ValueError(f"Expected the release tagged v{current}, got {tag}")
    if not check and tuple(map(int, version.split("."))) <= tuple(map(int, current.split("."))):
        print(f"No stable release newer than v{current} (upstream latest is {tag}).")
        return formula, current

    assets = {asset["name"]: asset["browser_download_url"] for asset in release["assets"]}
    digests = {archive: verified_digest(assets, version, archive) for archive in sorted(ARCHIVES)}

    def replace(match):
        indent, _, archive, _ = match.groups()
        return f'{indent}url "{DOWNLOADS}/v{version}/{archive}"\n{indent}sha256 "{digests[archive]}"'

    return FORMULA_ASSET.sub(replace, formula), version


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="Verify the formula's pinned release")
    args = parser.parse_args()
    original = FORMULA.read_text(encoding="utf-8")
    candidate, version = updated_formula(original, args.check)
    if args.check:
        if candidate != original:
            raise ValueError("Formula checksums differ from the published release")
    elif candidate != original:
        FORMULA.write_text(candidate, encoding="utf-8")
        print(f"version={version}")


if __name__ == "__main__":
    main()
