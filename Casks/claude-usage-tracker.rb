cask "claude-usage-tracker" do
  version "3.5.0"
  sha256 "14ce3e84d7bf0133c934cc82ae781d8df6b4a49cbec487646391c08a7d40ed5c"

  url "https://github.com/hamed-elfayome/Claude-Usage-Tracker/releases/download/v#{version}/Claude-Usage.zip"
  name "Claude Usage Tracker"
  desc "Native menu bar app for tracking Claude AI usage limits in real-time"
  homepage "https://github.com/hamed-elfayome/Claude-Usage-Tracker"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Claude Usage.app"

  zap trash: [
    "~/Library/Caches/HamedElfayome.Claude-Usage",
    "~/Library/HTTPStorages/HamedElfayome.Claude-Usage",
    "~/Library/HTTPStorages/HamedElfayome.Claude-Usage.binarycookies",
    "~/Library/Preferences/HamedElfayome.Claude-Usage.plist",
    "~/Library/WebKit/HamedElfayome.Claude-Usage",
  ]
end
