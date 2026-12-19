class Fcg < Formula
  desc "Worktree-aware code graph and universal trigram indexer with MCP server"
  homepage "https://github.com/TechDev009/fast-code-graph"
  version "0.7.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.7.0/fcg-aarch64-apple-darwin.tar.gz"
      sha256 "5dce3234f6e518a5c0e14f4ed599aa7dfc23a5af1d73c17b79e91bf347897ca9"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.7.0/fcg-x86_64-apple-darwin.tar.gz"
      sha256 "d73dc0133c18ad3058109bb9732ad0f0b011d997f40d2bfac1056c5a3778debd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.7.0/fcg-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ffd30d12b78ec3b179ad5ff9811a91a189d190dc1e962f099fd59cdbd9459ed"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.7.0/fcg-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b40d8d42c94db6fc86348f7b1bb0a7402f6def892e99d17369dda01341a24a72"
    end
  end

  def install
    bin.install "fcg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fcg --version")
  end
end
