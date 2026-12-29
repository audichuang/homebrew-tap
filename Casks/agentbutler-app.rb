cask "agentbutler-app" do
  version "0.1.16"
  sha256 "0f048b7cc3b08a9a9f9656f53b93df9a16e097e28b3a535022cc7a0f3c7efebc"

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
