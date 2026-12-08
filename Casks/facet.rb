cask "facet" do
  version "1.0.710"
  sha256 "d5adab37d08c8f0ecd113ea85f56d1f0f3e0cb4473d2dbfb54770476dc49ed44"

  # The release repo is private; this endpoint redirects to its signed asset URL.
  url "https://panes-ai.vercel.app/api/v1/download?file=Facet.zip&tag=v#{version}",
      verified: "panes-ai.vercel.app/api/v1/"
  name "Facet"
  desc "Web browser"
  homepage "https://panes.ai/"

  livecheck do
    url "https://panes-ai.vercel.app/api/v1/update"
    strategy :json do |json|
      json["version"]
    end
  end

  # The app updates itself from the same feed; brew installs it once.
  auto_updates true
  depends_on macos: :tahoe

  app "Facet.app"
end
