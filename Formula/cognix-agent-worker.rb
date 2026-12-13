class CognixAgentWorker < Formula
  desc "Cognix self-hosted agent worker"
  homepage "https://github.com/nrelab/cognix-agent-worker"
  version "2026-12-13-05-26-09"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-darwin-arm64.tar.gz"
      sha256 "1e955fef21bc39af068af9eba0352f678c60b7179876e471ea18d6ba11d94366"
    end
    on_intel do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-darwin-amd64.tar.gz"
      sha256 "ba59290540ea61de265a89cf09c007cb1cd8be7f720f631cbd772dfd7739d968"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-linux-arm64.tar.gz"
      sha256 "06e42cfd98d755bbcfe98f6e13f2dc89c634d323ea336cc26d11e402d39229e2"
    end
    on_intel do
      url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-linux-amd64.tar.gz"
      sha256 "0328c6c78b18ace2ff35a196b1ff5289864e1e5e0dc262e61254006715efbc28"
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
