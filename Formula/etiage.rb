class Etiage < Formula
  desc "Watch disk space on a macOS workstation and never delete"
  homepage "https://github.com/CleverCloud/etiage"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CleverCloud/etiage/releases/download/v0.1.0/etiage-aarch64-apple-darwin.tar.gz"
      sha256 "81bd79b2edee79982e8901e8b91f08f90c52b09307da3961048ce2054ba969f5"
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
    system "#{bin}/etiage", "--version"
  end
end
