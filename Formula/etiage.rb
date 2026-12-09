class Etiage < Formula
  desc "Watch disk space on a macOS workstation and never delete"
  homepage "https://github.com/CleverCloud/etiage"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CleverCloud/etiage/releases/download/v0.1.1/etiage-aarch64-apple-darwin.tar.gz"
      sha256 "3c63ea87b490cca6b510d11a43c122084a093589c93c727930bde447191687c2"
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
      Run `etiage installer` once. It writes the LaunchAgent and registers the
      local MCP server with every harness whose CLI is present. Paste the Claude
      Code hook it prints. The installer does not edit harness configuration.
    EOS
  end

  test do
    system bin/"etiage", "--version"
  end
end
