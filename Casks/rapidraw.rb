cask "rapidraw" do
  arch arm: "macos-15_aarch64", intel: "macos-15-intel_x64"

  version "1.7.4"
  sha256 arm:   "d1b1d073287ae51d0678714bfc4313d25a31b10285d1557809dfc8990e090b2a",
         intel: "837fe081b2c21cec3604d76d44140fa93ab6ef737732c9b2e6a093ea89bce652"

  url "https://github.com/CyberTimon/RapidRAW/releases/download/v#{version}/02_RapidRAW_v#{version}_#{arch}.dmg"
  name "RapidRAW"
  desc "RAW photo editor"
  homepage "https://github.com/CyberTimon/RapidRAW"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "RapidRAW.app"

  zap trash: [
    "~/Library/Application Support/io.github.CyberTimon.RapidRAW",
    "~/Library/Caches/io.github.CyberTimon.RapidRAW",
    "~/Library/Logs/io.github.CyberTimon.RapidRAW",
    "~/Library/WebKit/io.github.CyberTimon.RapidRAW",
  ]

  caveats <<~EOS
    The application is not signed or notarized by Apple. To open it, run

      xattr -r -d com.apple.quarantine /Applications/RapidRAW.app

    at your own risk.
  EOS
end
