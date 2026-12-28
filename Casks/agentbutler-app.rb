cask "agentbutler-app" do
  version "0.1.7"
  sha256 "fe9994588c3ff447354bf7f4fa2b44866403dfe46d90273ea15c83fe6c4f9de0"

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
