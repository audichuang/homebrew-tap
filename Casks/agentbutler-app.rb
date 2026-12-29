cask "agentbutler-app" do
  version "0.1.13"
  sha256 "45b3ea3bb994f52577de042559c0599130d086945d487cb99cf4ede1d9b78173"

  url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/AgentButler_#{version}_aarch64.dmg"
  name "AgentButler"
  desc "Manages the skills, MCP servers and sub-agents of AI coding agents"
  homepage "https://github.com/audichuang/agentbutler"

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "AgentButler.app"

  zap trash: [
    "~/Library/Application Support/com.audichuang.agentbutler",
    "~/Library/Logs/com.audichuang.agentbutler",
    "~/Library/Preferences/com.audichuang.agentbutler.plist",
    "~/Library/Saved Application State/com.audichuang.agentbutler.savedState",
  ]
end
