class GranterCli < Formula
  desc "Granter command-line tool"
  homepage "https://github.com/granter-biz"
  url "https://registry.npmjs.org/@granter-biz/cli/-/cli-0.13.0.tgz"
  sha256 "3c36b285b458eb8808047f9eb3d59ff44aded25486a6624006b81c76338e92a9"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/greedylabs/tap"
    manifest_sha256 "6eddca05e39eef70d2b091f678d69f9fe3101c0543c5e98acefe2fcd4a532ffa"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "1e5ca6e141499e7ea3f677aeb63a781aed1c5632c913d60b470597133aceb070"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ebdb0fe48e04e320e3ddf13c4b4270020f1cbdb64dcc1fa42ea0d245f95c6f51"
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    system bin/"granter", "config", "--api-key", "test"
    assert_match "API error 401", shell_output("#{bin}/granter tags 2>&1", 1)
  end
end
