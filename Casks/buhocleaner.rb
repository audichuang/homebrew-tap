cask "buhocleaner" do
  version "1.17.1,272"
  sha256 "3d1739e7c35a0543f1153156d9dbd5e0052dd631fd00e0834dbeb40baa48078a"

  url "https://pub-assets1.drbuho.com/buhocleaner/releases/buhocleaner_b#{version.csv.second}.dmg",
      verified: "pub-assets1.drbuho.com/buhocleaner/"
  name "BuhoCleaner"
  desc "Disk cleaner and app uninstaller"
  homepage "https://www.drbuho.com/buhocleaner"

  livecheck do
    url "https://pub-assets1.drbuho.com/buhocleaner/releases/appcast.xml"
    strategy :sparkle
  end

  # Sparkle updates the app itself; brew installs it once.
  auto_updates true
  depends_on :macos

  app "BuhoCleaner.app"
end
