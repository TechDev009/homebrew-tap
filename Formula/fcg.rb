class Fcg < Formula
  desc "Worktree-aware code graph and universal trigram indexer with MCP server"
  homepage "https://github.com/TechDev009/fast-code-graph"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.9.0/fcg-aarch64-apple-darwin.tar.gz"
      sha256 "399944588f2f706347c0bc36215efab4219b32cae56908432870470cbabf762e"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.9.0/fcg-x86_64-apple-darwin.tar.gz"
      sha256 "a69e60be3d20f5cc0d3e8082b1cd613c5939161a0b50ca2c5b85abef0ae6c2e7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.9.0/fcg-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2dc0b9e333f615892f5b43d63c40cd441de450a209306e11c1e8560bfec86130"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.9.0/fcg-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "46d74a8995e8b0a7d442cce4f0efce39fc6aaf19d09453e265e74001171dc0e6"
    end
  end

  def install
    bin.install "fcg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fcg --version")
  end
end
