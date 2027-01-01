cask "hdrview" do
  arch arm: "arm64", intel: "x86_64"

  version "3.2.0"
  sha256 arm:   "3de51b15de864a5c9feff43548e8fbab07e5a762f19be599f233de1cfde96607",
         intel: "b9b207686aaf84c23a3973732dd7a0e7fe4e9ec9a03e19735536d8b4babb4cc3"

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
