class EAgentTui < Formula
  desc "Terminal frontend for coding agents with a local session service"
  homepage "https://github.com/gloridifice/e-agent"
  version "0.5.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/gloridifice/e-agent/releases/download/v0.5.0/TUIONLY_e-tui-0.5.0-macos-arm64.tar.gz"
    sha256 "02d89513733d4fcffc5b4f47187faa037853d71393ca7d8ec0a1d3f403351363"

    depends_on arch: :arm64
    depends_on macos: :sonoma
  end

  on_linux do
    url "https://github.com/gloridifice/e-agent/releases/download/v0.5.0/TUIONLY_e-tui-0.5.0-linux-x64.tar.gz"
    sha256 "cdb8781c633ee27c85b09bb17d2bcd67d68a472e03e46b641452dcde39f5917e"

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
