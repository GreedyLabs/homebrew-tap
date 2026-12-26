# The server never completes `HEAD` requests, so download without them.
class NcloudDownloadStrategy < CurlDownloadStrategy
  private

  def resolve_url_basename_time_file_size(url, timeout: nil)
    [url, parse_basename(url), nil, nil, nil, false]
  end
end

class NcloudCli < Formula
  desc "Command-line interface for Naver Cloud Platform"
  homepage "https://cli.ncloud-docs.com/docs/guide"
  url "https://www.ncloud.com/api/support/download/files/cli/CLI_1.1.31_20261124.zip",
      using: NcloudDownloadStrategy
  version "1.1.31"
  sha256 "de6f69949f51155593bbc8603f92ebd82792989aef25897597460f1a8597eee3"
  license :cannot_represent

  livecheck do
    url "https://cli.ncloud-docs.com/docs/guide-clichange"
    regex(/CLI[._-]v?(\d+(?:\.\d+)+)[._-](?:\d{8}).zip/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| match[0] }
    end
  end

  bottle do
    root_url "https://ghcr.io/v2/greedylabs/tap"
    manifest_sha256 "839e6d03c3d96410bb6b17456ac72ba76d27b665e73b3f3824377a2639f4bd3b"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "6ed4b59d766fa6bac129bfd7c72a057bd4c4519d4cd8d0ad5db28573e5311dec"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f77dd9c0b527bdf619e1f4ea8ec32b23356a6627c0e390d923159ac0e4bfad6e"
  end

  depends_on "openjdk"

  def install
    jar_name = "ncloud-api-cli-#{version}-SNAPSHOT-jar-with-dependencies.jar"
    libexec.install "cli_linux/lib/#{jar_name}"
    bin.write_jar_script libexec/jar_name, "ncloud"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ncloud --version")
    assert_match "credentials are not set yet.", shell_output("#{bin}/ncloud vpc", 1)
  end
end
