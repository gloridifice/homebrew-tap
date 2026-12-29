cask "e-agent" do
  version "0.5.2"
  sha256 "3e0ff610d0d82c3abbd0115648635eba9d51c942e5f277df2ae6663f026bf18e"

  url "https://github.com/gloridifice/e-agent/releases/download/v0.5.2/e-desktop-0.5.2-macos-arm64.dmg"
  name "e Desktop"
  desc "Desktop and terminal frontend for coding agents"
  homepage "https://github.com/gloridifice/e-agent"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "e Desktop.app"
end
