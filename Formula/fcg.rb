class Fcg < Formula
  desc "Fast, lock-free, worktree-aware code graph and universal trigram indexer with MCP stdio server"
  homepage "https://github.com/TechDev009/fast-code-graph"
  version "0.3.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.3.3/fcg-aarch64-apple-darwin.tar.gz"
      sha256 "2514f81f2edbbe46d28289b4d3789d88911b993dc2dadc1c9b8d864b042e2412"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.3.3/fcg-x86_64-apple-darwin.tar.gz"
      sha256 "9ed34886d53e6cb630667116d616675ff04ebe8da741474598030de54f556461"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.3.3/fcg-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b08e668f7f5dabb914826d96ded264733fa2d929cb273cda175781404aee2840"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.3.3/fcg-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd6d6ccb30c75d861a0829e8c02b096c9ed50433d3149c2cd211a3b322678d86"
    end
  end

  def install
    bin.install "fcg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fcg --version")
  end
end
