class CognixAgentWorker < Formula
  desc "Cognix self-hosted agent worker"
  homepage "https://github.com/nrelab/cognix-agent-worker"
  version "2026-12-30-19-44-22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-darwin-arm64.tar.gz"
      sha256 "29327b96040054bdb2e2cb666ee5361e5783d3c92b1b6f4210a376beae1a0c6a"
    end
    on_intel do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-darwin-amd64.tar.gz"
      sha256 "1e4b71d957bf29af17e532752a36fba7d886a3ca23e8997457ba6811f15f753d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-linux-arm64.tar.gz"
      sha256 "252a96a9a9561a613da168325bddd349f8d3a8931148285fe49eab3430ac20cd"
    end
    on_intel do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-linux-amd64.tar.gz"
      sha256 "ff9c7ee4904ee1e94d48e8856b5d18461e0f58aa16cb270f8ce5de208102738c"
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
