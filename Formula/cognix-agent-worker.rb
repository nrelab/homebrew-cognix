class CognixAgentWorker < Formula
  desc "Cognix self-hosted agent worker"
  homepage "https://github.com/nrelab/cognix-agent-worker"
  version "2026-12-06-19-26-59"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-darwin-arm64.tar.gz"
      sha256 "e21f522a7cfbef23e7f08d5b689e7bab0cad0f6666d4c852bc952031cffc6ef9"
    end
    on_intel do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-darwin-amd64.tar.gz"
      sha256 "47c924c829ed83e619158feedf7cff5bb97b747f9841f888a2ac192dc74b3679"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-linux-arm64.tar.gz"
      sha256 "b44e02cac374b622483dd45b57c8b214ee1400084df68184fa7d01500b138362"
    end
    on_intel do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-linux-amd64.tar.gz"
      sha256 "b95a8ef23eefffa8ef4cf8966eaf078137a6d980773ebb078aef8d9944649163"
    end
  end

  livecheck do
    url "https://github.com/nrelab/cognix-agent-worker"
    strategy :github_latest
  end

  def install
    bin.install "cognix-agent-worker"
  end

  test do
    assert_path_exists bin/"cognix-agent-worker"
  end
end
