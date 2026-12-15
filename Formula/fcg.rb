class Fcg < Formula
  desc "Fast, lock-free, worktree-aware code graph and universal trigram indexer with MCP stdio server"
  homepage "https://github.com/TechDev009/fast-code-graph"
  version "0.3.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.3.2/fcg-aarch64-apple-darwin.tar.gz"
      sha256 "10b61222203f5beddd4c5d5196b35828605a030d6a6a8b51b1f79132564a3041"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.3.2/fcg-x86_64-apple-darwin.tar.gz"
      sha256 "235b5f3accf40fe3e8a920542c23fe39336cc52e38d03ff2153de71de364aa78"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.3.2/fcg-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5beef7005bebfcb0743399ad978b9098d31f7e695dc8b5075cfeae0f834af0eb"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.3.2/fcg-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "32e602fea555710fd0ff45ac181baa9c360f534b18eb591cdd6a7b04aed82f1d"
    end
  end

  def install
    bin.install "fcg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fcg --version")
  end
end
