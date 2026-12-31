class EAgentTui < Formula
  desc "Terminal frontend for coding agents with a local session service"
  homepage "https://github.com/gloridifice/e-agent"
  version "0.5.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    url "https://github.com/gloridifice/e-agent/releases/download/v0.5.3/TUIONLY_e-tui-0.5.3-macos-arm64.tar.gz"
    sha256 "34cc79ce88ed021e485456e0b4570765b0871059e1d0bb8735cadb3c2dcd264c"

    depends_on arch: :arm64
    depends_on macos: :sonoma
  end

  on_linux do
    url "https://github.com/gloridifice/e-agent/releases/download/v0.5.3/TUIONLY_e-tui-0.5.3-linux-x64.tar.gz"
    sha256 "0ffd5ff8db9557190bf657df2dcce9729470659526b13a6e38b865ccc51bd535"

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
