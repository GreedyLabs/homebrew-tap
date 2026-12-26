cask "neo" do
  arch arm: "-arm64"

  version "2.0.3"
  sha256 arm:   "8c67c2b089519f6bc456804544f9259edb78924b1390c59f5a8850426e2977ac",
         intel: "3e17946926f677c692df72e30163de47f71966eddd28ca7925cdbbbe721507e6"

  url "https://github.com/hughhowey/neo/releases/download/v#{version}/NEO-#{version}#{arch}.dmg"
  name "NEO"
  desc "Distraction-free word processor for authors"
  homepage "https://github.com/hughhowey/neo"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "NEO.app"

  zap trash: "~/Library/Application Support/neo"
end
