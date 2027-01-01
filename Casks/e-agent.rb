cask "e-agent" do
  version "0.5.4"
  sha256 "b6407eca275b882a2e6f26a93ce05795253edadbe31bc2bdcb9b9b23148b42a1"

  url "https://github.com/gloridifice/e-agent/releases/download/v0.5.4/e-desktop-0.5.4-macos-arm64.dmg"
  name "e Desktop"
  desc "Desktop and terminal frontend for coding agents"
  homepage "https://github.com/gloridifice/e-agent"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "e Desktop.app"
end
