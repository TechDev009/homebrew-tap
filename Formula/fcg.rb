class Fcg < Formula
  desc "Fast, lock-free, worktree-aware code graph and universal trigram indexer with MCP stdio server"
  homepage "https://github.com/TechDev009/fast-code-graph"
  version "0.3.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.3.5/fcg-aarch64-apple-darwin.tar.gz"
      sha256 "5951352f9c7f2577f59cdcba1d05ed7982f750cd572fc3d5e691c2fb0a5b66e4"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.3.5/fcg-x86_64-apple-darwin.tar.gz"
      sha256 "222b4f9b514a60a2d345981eb998557af2c4ea326ca03c487bc4e664836169a4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.3.5/fcg-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ee7d5be7ac8e446e2cd08ddb8d25da3fbb8b3cdd64fcfc085423ce59922190a8"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.3.5/fcg-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "be89f09b3f8a1513b64a627dfa59949dbd78e8a45461daebec69da148706ba9f"
    end
  end

  def install
    bin.install "fcg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fcg --version")
  end
end
