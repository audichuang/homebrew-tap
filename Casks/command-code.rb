cask "command-code" do
  version "0.2.3"
  sha256 "3a07da4738e3d9526d7c98bc7230429d991c894f6a815c004093123e0850f577"

  url "https://github.com/CommandCodeAI/gui/releases/download/v#{version}/CommandCode-#{version}-macOS-Apple-Silicon-arm64.zip",
      verified: "github.com/CommandCodeAI/gui/"
  name "Command Code"
  desc "Desktop app for the Command Code coding agent"
  homepage "https://commandcode.ai/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # electron-updater follows the GitHub releases; brew installs it once.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Command Code.app"
end
