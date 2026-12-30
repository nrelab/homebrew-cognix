cask "cognix-agent-worker" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2026-12-30-19-38-34"
  sha256 arm:          "f0ccac9cb239b8b6b0c850323816c50df4d35a95304038571d1384ed64054869",
         intel:        "8368eff23b9c251b061d344fb3bbf5f87953b14e8ff2412ba22faba6bae8f22f",
         arm64_linux:  "cdbb8407a960e5d750767154cad92c75db08bab80d47bf5c4ea9eb3daf2cf86e",
         x86_64_linux: "b40d6ca6c647f518e1f18238ebd5bdc5d9bea7aded4ef771adc11e3f63fd768b"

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
