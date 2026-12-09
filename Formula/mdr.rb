class Mdr < Formula
  desc "A lightweight Markdown viewer with Mermaid diagram support"
  homepage "https://github.com/CleverCloud/mdr"
  version "0.7.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CleverCloud/mdr/releases/download/v0.7.1/mdr-aarch64-apple-darwin.tar.gz"
      sha256 "f8dde350b470ac0db2676d7b1d12a78b0c3c89a9b3cab4f43ee0da46fee80c40"
    else
      url "https://github.com/CleverCloud/mdr/releases/download/v0.7.1/mdr-x86_64-apple-darwin.tar.gz"
      sha256 "4e1013312c7a26e2dff2d53f26da523477a3e3f9a3df86ca64ab35e8c79a0209"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CleverCloud/mdr/releases/download/v0.7.1/mdr-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "48426683280f93d63586397f3800e35def7e9ca451d977fd0ee373f5969e0991"
    else
      url "https://github.com/CleverCloud/mdr/releases/download/v0.7.1/mdr-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "315f76e017d31dac8390fff3a4dba2fa893696e35903468f2d6a4a55ff774bf3"
    end
  end

  def install
    bin.install "mdr"
  end

  test do
    system "#{bin}/mdr", "--version"
  end
end
