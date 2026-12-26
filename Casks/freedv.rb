cask "freedv" do
  version "3.0.0"
  sha256 "a6deea89529efe4535fb6456aff33a4591cb74d7452d4e0830eab5203d387df4"

  url "https://github.com/freedv/freedv-gui/releases/download/v#{version}/FreeDV-#{version}.dmg"
  name "FreeDV"
  desc "Digital voice modem for HF amateur radio"
  homepage "https://freedv.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "FreeDV.app"

  uninstall quit: "org.freedv.freedv"

  zap trash: [
    "~/Library/Preferences/FreeDV Preferences",
    "~/Library/Preferences/FreeDV-State Preferences",
    "~/Library/Preferences/org.freedv.freedv.plist",
  ]
end
