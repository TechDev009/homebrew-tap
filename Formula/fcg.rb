class Fcg < Formula
  desc "Fast, lock-free, worktree-aware code graph and universal trigram indexer with MCP stdio server"
  homepage "https://github.com/TechDev009/fast-code-graph"
  version "0.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.4.0/fcg-aarch64-apple-darwin.tar.gz"
      sha256 "609a31cfa6c9f73af1743f9a2a64fbc0fd6cc0aae7bb0c01fdec5325afbb5bd0"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.4.0/fcg-x86_64-apple-darwin.tar.gz"
      sha256 "c96bbff7c2e35eef57a9a9f7eef7847171e23223a937ecc01842dd6f9dbd8049"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.4.0/fcg-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7c5780ba99229c8ceb11c467145f5390e404afd157b9ac397c367407e68de589"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.4.0/fcg-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ac7519c0cce86ce6d7b31cc17675ebaed53fc97b87999fddc661befdba5fa2b2"
    end
  end

  def install
    bin.install "fcg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fcg --version")
  end
end
