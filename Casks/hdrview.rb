cask "hdrview" do
  arch arm: "arm64", intel: "x86_64"

  version "3.1.0"
  sha256 arm:   "dcb987f6e47fe08de89345e58f2ec44398632315d9b846db7c6afa25828ed59d",
         intel: "5f550d903aa186c608c16674bdc41a167e352b2955b124c84465a51be1f25d06"

  url "https://github.com/wkjarosz/hdrview/releases/download/v#{version}/HDRView-#{version}-#{arch}.dmg"
  name "HDRView"
  desc "High-dynamic range image viewer and comparison tool"
  homepage "https://github.com/wkjarosz/hdrview"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "HDRView.app"

  zap trash: [
    "~/Library/Application Support/HDRView",
    "~/Library/Preferences/com.im.hdrview.hdrview.plist",
    "~/Library/Saved Application State/com.im.hdrview.hdrview.savedState",
  ]

  caveats <<~EOS
    The application is not signed or notarized by Apple. To open it, run

      xattr -r -d com.apple.quarantine /Applications/HDRView.app

    at your own risk.
  EOS
end
