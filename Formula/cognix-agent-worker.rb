class CognixAgentWorker < Formula
  desc "Cognix self-hosted agent worker"
  homepage "https://github.com/nrelab/cognix-agent-worker"
  version "2026-12-30-19-54-26"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-darwin-arm64.tar.gz"
      sha256 "3f7f029e3295dc647287b42811c599dc23c8f312c6b896a16615282744d0791f"
    end
    on_intel do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-darwin-amd64.tar.gz"
      sha256 "839efbb617a75e672eaa984dece0539893d9accf336fb43d35aa22d46ae62bc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-linux-arm64.tar.gz"
      sha256 "7d209256776750e1d0dfc250234428ff48673f76dc4a131accf4e8cf553a7ea1"
    end
    on_intel do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-linux-amd64.tar.gz"
      sha256 "e8a1ce0630375da9df17db8c701f66b496dac3125b2025aa1b152f4e9c23aa70"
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
