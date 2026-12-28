cask "agentbutler-app" do
  version "0.1.8"
  sha256 "a068d58daf9ea9331a16f05447a4b5d0c282d5b2633d1c4320eeb7ab2e30406b"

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
