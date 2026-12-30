cask "cognix-agent-worker" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2026-12-30-19-37-48"
  sha256 arm:          "229c838689717db84807d3648ccafe9a6fef5736496f583e7dcd3c21ae98d2fb",
         intel:        "f44641e3330d29a7c4ef2f5a9c3801919d1f4b07630525a0e598aa745dc202b5",
         arm64_linux:  "23e5bf4927f7c2467aa82a9e18a8ad4bdddbbcf18ea12789ace8da44c2881127",
         x86_64_linux: "a4ffa6c56eb9934e82866a683a33d3a4ca255d50f470d4cdb0345491ca2d2946"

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
