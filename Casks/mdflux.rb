cask "mdflux" do
  version "0.3.1-fork.1"
  sha256 "568ebec96f7dba0295c34abd3b74abb409c74e5daab56edd80db3430f4bedda7"

  url "https://github.com/audichuang/mdflux/releases/download/v#{version}/MDFlux_#{version}_aarch64.dmg"
  name "MDFlux"
  desc "Convert documents to clean Markdown"
  homepage "https://github.com/audichuang/mdflux"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-fork\.\d+)?)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  # Keep in sync with tauri.conf.json bundle.macOS.minimumSystemVersion (14.0).
  depends_on macos: ">= :sonoma"

  app "MDFlux.app"

  zap trash: [
    "~/Library/Application Support/com.projektvisyo.mdflux",
    "~/Library/Caches/com.projektvisyo.mdflux",
    "~/Library/HTTPStorages/com.projektvisyo.mdflux",
    "~/Library/Preferences/com.projektvisyo.mdflux.plist",
    "~/Library/Saved Application State/com.projektvisyo.mdflux.savedState",
    "~/Library/WebKit/com.projektvisyo.mdflux",
  ]
end
