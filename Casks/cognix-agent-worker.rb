cask "cognix-agent-worker" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2026-12-30-19-54-26"
  sha256 arm:          "3f7f029e3295dc647287b42811c599dc23c8f312c6b896a16615282744d0791f",
         intel:        "839efbb617a75e672eaa984dece0539893d9accf336fb43d35aa22d46ae62bc6",
         arm64_linux:  "7d209256776750e1d0dfc250234428ff48673f76dc4a131accf4e8cf553a7ea1",
         x86_64_linux: "e8a1ce0630375da9df17db8c701f66b496dac3125b2025aa1b152f4e9c23aa70"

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
