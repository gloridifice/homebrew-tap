class EAgentTui < Formula
  desc "Terminal frontend for coding agents with a local session service"
  homepage "https://github.com/gloridifice/e-agent"
  version "0.5.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/gloridifice/e-agent/releases/download/v0.5.4/TUIONLY_e-tui-0.5.4-macos-arm64.tar.gz"
    sha256 "79d66bcf08b25b129bad5e93b78537087959d4a822d5ef3f5ef0a93f6f73adb4"

    depends_on arch: :arm64
    depends_on macos: :sonoma
  end

  on_linux do
    url "https://github.com/gloridifice/e-agent/releases/download/v0.5.4/TUIONLY_e-tui-0.5.4-linux-x64.tar.gz"
    sha256 "4397a4e4de0d95156830444fa0b88cb364c7a0f743da8e2e2f2c2a75e797c220"

    depends_on arch: :x86_64
  end

  def install
    bin.install "e", "e-server"
    pkgshare.install "LICENSE-MIT", "LICENSE-APACHE", "KaTeX-OFL.txt", "gpu-lexer-MIT.txt"
  end

  test do
    system bin/"e", "--help"
    system bin/"e-server", "--help"
  end
end
