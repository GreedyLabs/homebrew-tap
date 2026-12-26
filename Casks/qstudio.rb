cask "qstudio" do
  version "5.09"
  sha256 "942a96702506dee38e0a0c96f3be6e10caa53f28b3010b5b387247bbba06b639"

  url "https://github.com/timeseries/qstudio/releases/download/#{version}/qstudio.jar"
  name "qstudio"
  desc "Free SQL Analysis Tool"
  homepage "https://www.timestored.com/qstudio/"

  livecheck do
    url :url
    strategy :github_latest
  end

  command_wrapper "qstudio",
                  executable: "java",
                  args:       ["-jar", "#{staged_path}/qstudio.jar"]

  zap trash: [
    "~/Library/Preferences/com.timestored.qstudio.plist",
    "~/qStudio",
  ]

  caveats do
    depends_on_java "8+"
  end
end
