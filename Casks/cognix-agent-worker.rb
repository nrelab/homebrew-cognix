cask "cognix-agent-worker" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2026-12-30-19-44-06"
  sha256 arm:          "b8d5a61bc8cb791e815cc85dfa5400628fa0a113aa23b951169b01a39ccb8fdd",
         intel:        "09ebbd36b58498c21e3a3ea6410987392b710a23ab82b62220a419fd66bba3fa",
         arm64_linux:  "812ecd383244cc01c90665e5e8ac06db6866bba54dc7ede95d64fe7dbf4a5177",
         x86_64_linux: "03d73ac8e8ca89c271bfbf1a664971a90c077b30985400d2b60dc8cd1ad092d2"

  url "https://github.com/nrelab/cognix-agent-worker/releases/download/v#{version}/cognix-agent-worker-#{os}-#{arch}.tar.gz"
  name "Cognix Agent Worker"
  desc "Self-hosted worker for Cognix automation tasks"
  homepage "https://github.com/nrelab/cognix-agent-worker"

  livecheck do
    url "https://github.com/nrelab/cognix-agent-worker"
    strategy :github_latest
    regex(/v?(\d{4}-\d{2}-\d{2}-\d{2}-\d{2}-\d{2})/)
  end

  binary "cognix-agent-worker"
end
