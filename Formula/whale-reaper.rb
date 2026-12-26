class WhaleReaper < Formula
  desc "Monitor and cut the CPU usage of Whale Helper"
  homepage "https://github.com/daeho-ro/whale-reaper"
  url "https://github.com/daeho-ro/whale-reaper/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "dcfa08e491e7834d99af7965a81d3295401357fa68db363e57593130b1408c91"
  license "MIT"

  bottle do
    root_url "https://ghcr.io/v2/greedylabs/tap"
    manifest_sha256 "ce4edfdb186c5f00465270495d7157828879aa76fcfbd0e980f4618b3515934f"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "62a2e1bc4f4b9ac490974b20648e1fc9a45a0fb78c859d7a16fe0b0472624d38"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1821cc94edbc49a415cc74bce3be117966a891569a61fd534c3555df90d3158d"
  end

  def install
    bin.install "main.sh" => "whale-reaper"

    config = pkgetc/"config"
    config.write <<~EOS unless config.exist?
      WHALE_CPU_THRESHOLD=20
    EOS

    (var/"log/whale-reaper").mkpath
  end

  service do
    run [opt_bin/"whale-reaper"]
    run_type :interval
    interval 600
    log_path var/"log/whale-reaper/info.log"
    error_log_path var/"log/whale-reaper/err.log"
  end

  test do
    assert_match "자동 종료 스크립트", shell_output("cat #{bin}/whale-reaper")
  end
end
