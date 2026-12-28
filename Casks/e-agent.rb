cask "e-agent" do
  version "0.5.0"
  sha256 "048d2ad5d4a148de2a08ba834dc17b16ed51af8f99090f6e7458327e863bec36"

  url "https://github.com/gloridifice/e-agent/releases/download/v0.5.0/e-desktop-0.5.0-macos-arm64.dmg"
  name "e Desktop"
  desc "Desktop and terminal frontend for coding agents"
  homepage "https://github.com/gloridifice/e-agent"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "e Desktop.app"
end
