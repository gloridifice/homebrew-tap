cask "e-agent" do
  version "0.5.3"
  sha256 "7e16f7c85c04dd6787d9745fea00cb6220248c67d2cc0a52696e4fdba4a4859d"

  url "https://github.com/gloridifice/e-agent/releases/download/v0.5.3/e-desktop-0.5.3-macos-arm64.dmg"
  name "e Desktop"
  desc "Desktop and terminal frontend for coding agents"
  homepage "https://github.com/gloridifice/e-agent"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "e Desktop.app"
end
