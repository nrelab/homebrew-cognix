class CognixAgentWorker < Formula
  desc "Cognix self-hosted agent worker"
  homepage "https://github.com/nrelab/cognix-agent-worker"
  version "2026-12-30-19-37-48"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-darwin-arm64.tar.gz"
      sha256 "229c838689717db84807d3648ccafe9a6fef5736496f583e7dcd3c21ae98d2fb"
    end
    on_intel do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-darwin-amd64.tar.gz"
      sha256 "f44641e3330d29a7c4ef2f5a9c3801919d1f4b07630525a0e598aa745dc202b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-linux-arm64.tar.gz"
      sha256 "23e5bf4927f7c2467aa82a9e18a8ad4bdddbbcf18ea12789ace8da44c2881127"
    end
    on_intel do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-linux-amd64.tar.gz"
      sha256 "a4ffa6c56eb9934e82866a683a33d3a4ca255d50f470d4cdb0345491ca2d2946"
    end
  end

  livecheck do
    url "https://github.com/nrelab/cognix-agent-worker"
    strategy :github_latest
    regex(/v?(\d{4}-\d{2}-\d{2}-\d{2}-\d{2}-\d{2})/)
  end

  def install
    bin.install "cognix-agent-worker"
  end

  test do
    assert_path_exists bin/"cognix-agent-worker"
  end
end
