cask "cognix-agent-worker" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2026-12-30-18-38-47"
  sha256 arm:          "a13ef2a1b718ba14db9003f90d5294dc7d4d70cb7e60c73de06a3f015627fabe",
         intel:        "51393e1ede7011b60b1f2aa8d9dfb7f70036c6d09eeb9a3b6be60c51dd3980ab",
         arm64_linux:  "30ab37d172840310f73ef8e5d91d4d40ac138274e227a846bc99d599d3b37e86",
         x86_64_linux: "65aed8d0496cee53fab2c7db2e94d012dca255caa7dd64b0633dc5139340675a"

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
