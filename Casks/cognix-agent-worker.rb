cask "cognix-agent-worker" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2026-12-30-19-24-27"
  sha256 arm:          "cd36dd26ed0a250307db81af72c367f9634f7a2587bfc62f05a0dd7db1944c2a",
         intel:        "2db470b69ecf3b0482d7bb9836f01709487f9a2722948e871352c6ccaf55332b",
         arm64_linux:  "fc3f9ca8a3ae169d0679f13a2e547e9ac7a6706f37f5cede6fd9b1f3ed6f18ec",
         x86_64_linux: "7788f79617d06c4ce49ca45fe821737746a6915736bb5727ff42cda073386b6d"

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
