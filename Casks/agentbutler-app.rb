cask "agentbutler-app" do
  version "0.1.14"
  sha256 "30d98f649c3d7ae1b04c97c643dde8566baa9decbc57d2cc2024bb2944785d9b"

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
