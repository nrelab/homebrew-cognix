cask "cognix-agent-worker" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2026-12-30-19-49-38"
  sha256 arm:          "aa17ac96f17718d59edfa7f666f6e5785a6cf05fcc15d044967d463c007a8028",
         intel:        "1152596c6274357332d424060586666a807cbc9236918d0e016a40d86b69b882",
         arm64_linux:  "9a75e14bf8110ffa7d757fda713aed5d33db30fa8def0c4ef372dafdce57bebe",
         x86_64_linux: "279ced960daa49c722d4fba420f3ffe7f6a3b98f6ad626e7532346c27f81d34b"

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
