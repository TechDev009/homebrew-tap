class Fcg < Formula
  desc "Fast, lock-free, worktree-aware code graph and universal trigram indexer with MCP stdio server"
  homepage "https://github.com/TechDev009/fast-code-graph"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.5.0/fcg-aarch64-apple-darwin.tar.gz"
      sha256 "d658346cdb98cc249a37ae6a3dd239d974b2aacc575ae7b692b258f4c14fc234"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.5.0/fcg-x86_64-apple-darwin.tar.gz"
      sha256 "abea01d92b89174623ae5236d5bcecdd7a834cd6a47d5ea84635061cfbfd4068"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.5.0/fcg-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cea48c9e009a5cc3c09d628090c8229aa3c30c671434d62136c88253272cd588"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.5.0/fcg-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9f55e0b9afa97f1aa214d2ce27cc32c053fe6930ab8018f534cca3dd2d0b81c9"
    end
  end

  def install
    bin.install "fcg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fcg --version")
  end
end
