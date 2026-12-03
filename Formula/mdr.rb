class Mdr < Formula
  desc "A lightweight Markdown viewer with Mermaid diagram support"
  homepage "https://github.com/CleverCloud/mdr"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CleverCloud/mdr/releases/download/v0.7.0/mdr-aarch64-apple-darwin.tar.gz"
      sha256 "fa222e2629163d97cf3e95f063f457aab7273029d30a9e88421f9eacb8e41fb2"
    else
      url "https://github.com/CleverCloud/mdr/releases/download/v0.7.0/mdr-x86_64-apple-darwin.tar.gz"
      sha256 "3b2cf8491489a44ca0d46599b346fda2e90da2158b6217483091e93ed188b940"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CleverCloud/mdr/releases/download/v0.7.0/mdr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c5cd2b29ab596c7d84aaf0fda079c499d908d9cac85fa6f904ff2ca121479626"
    else
      url "https://github.com/CleverCloud/mdr/releases/download/v0.7.0/mdr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "29e8fe20f13be807490799da21a8193e8c561b44039beffa50933e1b95fe390e"
    end
  end

  def install
    bin.install "mdr"
  end

  test do
    system "#{bin}/mdr", "--version"
  end
end
