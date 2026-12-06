class Llamington < Formula
  desc "Single-binary coding agent for local and cloud models"
  homepage "https://github.com/undefinedopcode/llamington"
  url "https://github.com/undefinedopcode/llamington/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "f4c8c44b3a82596da6185a36e1e8af37a15e3e804c2e7a4bc3de510a71bbdd57"
  license "MIT"

  head "https://github.com/undefinedopcode/llamington.git", branch: "main"

  depends_on "go" => :build
  depends_on "node" => :build

  deny_network_access!

  def fetch
    system "go", "mod", "download"

    cd "internal/webui/frontend" do
      npm_cache = HOMEBREW_CACHE/"npm_cache"
      npm_cache.mkpath
      system "npm", "ci", "--no-audit", "--no-fund", "--cache", npm_cache.to_s
    end
  end

  def install
    cd "internal/webui/frontend" do
      system "./node_modules/.bin/vite", "build"
    end

    system "go", "build",
           *std_go_args(
             output: bin/"llamington",
             ldflags: "-X github.com/undefinedopcode/ollama-acp/internal/version.Version=#{version}",
           ),
           "./cmd/llamington"
  end

  test do
    assert_match "Usage", shell_output("#{bin}/llamington -h 2>&1")
  end
end