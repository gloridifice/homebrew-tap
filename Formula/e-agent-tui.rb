class EAgentTui < Formula
  desc "Terminal frontend for coding agents with a local session service"
  homepage "https://github.com/gloridifice/e-agent"
  version "0.5.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/gloridifice/e-agent/releases/download/v0.5.2/TUIONLY_e-tui-0.5.2-macos-arm64.tar.gz"
    sha256 "fb9f17de82acbf8f83137dfe3a0c42d8854cfe72252211a558c49ee1a9fbfcbf"

    depends_on arch: :arm64
    depends_on macos: :sonoma
  end

  on_linux do
    url "https://github.com/gloridifice/e-agent/releases/download/v0.5.2/TUIONLY_e-tui-0.5.2-linux-x64.tar.gz"
    sha256 "7a117abb41e2bb64090e764d8e529c29da9fb18a1ff0fe1d889784056cea40d1"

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
