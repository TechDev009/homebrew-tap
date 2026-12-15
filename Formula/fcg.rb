class Fcg < Formula
  desc "Fast, lock-free, worktree-aware code graph and universal trigram indexer with MCP stdio server"
  homepage "https://github.com/TechDev009/fast-code-graph"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.3.1/fcg-aarch64-apple-darwin.tar.gz"
      sha256 "f2f7c32e795ecd49f94ed21b73130592c680a75e5c62350e9f89f6c698cb0d27"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.3.1/fcg-x86_64-apple-darwin.tar.gz"
      sha256 "a19b5ca2162f32fa643e8e3bb27eed5db9b88ff73386105746fa377ad5c4ca2a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.3.1/fcg-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d3472204b384cc7f73a4eb4630eef8d429cea8603d8e3ed9cdc9e651d9d44424"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.3.1/fcg-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "47ca44bd543cc4577e561b2a9adae419e4f807ec760e8b984e23f9bc36cc2198"
    end
  end

  def install
    bin.install "fcg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fcg --version")
  end
end
