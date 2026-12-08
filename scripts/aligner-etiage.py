#!/usr/bin/env python3
"""Point Formula/etiage.rb at the latest CleverCloud/etiage macOS release.

Same tap as mdr. Exit 0 when the formula is rewritten or already current.
"""

import hashlib
import io
import json
import tarfile
import urllib.error
import urllib.request
from pathlib import Path

DEPOT = "CleverCloud/etiage"
AGENT = "clevercloud-homebrew-misc"
ARCHIVE = "etiage-aarch64-apple-darwin.tar.gz"
RACINE = Path(__file__).resolve().parent.parent
FORMULE = RACINE / "Formula" / "etiage.rb"


def lire_json(url: str) -> dict:
    requete = urllib.request.Request(
        url,
        headers={"User-Agent": AGENT, "Accept": "application/vnd.github+json"},
    )
    with urllib.request.urlopen(requete, timeout=60) as reponse:
        return json.load(reponse)


def telecharger(url: str) -> bytes:
    requete = urllib.request.Request(url, headers={"User-Agent": AGENT})
    with urllib.request.urlopen(requete, timeout=120) as reponse:
        return reponse.read()


def formule(version: str, sha: str) -> str:
    # Regenerated in full. A diff is a new release, not a hand edit to keep.
    return f"""class Etiage < Formula
  desc "Watch disk space on a macOS workstation and never delete"
  homepage "https://github.com/{DEPOT}"
  version "{version}"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/{DEPOT}/releases/download/v{version}/{ARCHIVE}"
      sha256 "{sha}"
    else
      odie "etiage publishes an Apple Silicon build only"
    end
  end

  def install
    bin.install "etiage"
  end

  def caveats
    <<~EOS
      etiage measures and warns. It never deletes, and it does not start by itself.
      Run `etiage installer` once to write the LaunchAgent and print the two
      blocks to paste by hand. The installer does not edit harness configuration.
    EOS
  end

  test do
    system "#{{bin}}/etiage", "--version"
  end
end
"""


def archive_contient_le_binaire(donnees: bytes) -> None:
    with tarfile.open(fileobj=io.BytesIO(donnees), mode="r:gz") as archive:
        noms = archive.getnames()
    if "etiage" not in noms:
        raise SystemExit(f"archive has no top-level etiage binary: {noms}")


def main() -> None:
    release = lire_json(f"https://api.github.com/repos/{DEPOT}/releases/latest")
    etiquette = release.get("tag_name") or ""
    if not etiquette.startswith("v"):
        raise SystemExit(f"unexpected tag: {etiquette!r}")
    version = etiquette[1:]
    noms = [asset.get("name") for asset in release.get("assets") or []]
    if ARCHIVE not in noms:
        raise SystemExit(f"{ARCHIVE} missing from {etiquette} ({noms})")
    url = f"https://github.com/{DEPOT}/releases/download/{etiquette}/{ARCHIVE}"
    donnees = telecharger(url)
    archive_contient_le_binaire(donnees)
    sha = hashlib.sha256(donnees).hexdigest()
    texte = formule(version, sha)
    if FORMULE.is_file() and FORMULE.read_text() == texte:
        print(f"unchanged {version}")
        return
    FORMULE.parent.mkdir(parents=True, exist_ok=True)
    FORMULE.write_text(texte)
    print(f"updated {version}")


if __name__ == "__main__":
    try:
        main()
    except urllib.error.URLError as erreur:
        raise SystemExit(f"network: {erreur}") from erreur
