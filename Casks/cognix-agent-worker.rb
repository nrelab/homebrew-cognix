cask "cognix-agent-worker" do
  arch arm: "arm64", intel: "amd64"
  os macos: "darwin", linux: "linux"

  version "2026-12-30-19-44-22"
  sha256 arm:          "29327b96040054bdb2e2cb666ee5361e5783d3c92b1b6f4210a376beae1a0c6a",
         intel:        "1e4b71d957bf29af17e532752a36fba7d886a3ca23e8997457ba6811f15f753d",
         arm64_linux:  "252a96a9a9561a613da168325bddd349f8d3a8931148285fe49eab3430ac20cd",
         x86_64_linux: "ff9c7ee4904ee1e94d48e8856b5d18461e0f58aa16cb270f8ce5de208102738c"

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
