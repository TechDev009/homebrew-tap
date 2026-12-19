class Fcg < Formula
  desc "Worktree-aware code graph and universal trigram indexer with MCP server"
  homepage "https://github.com/TechDev009/fast-code-graph"
  version "0.6.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.6.0/fcg-aarch64-apple-darwin.tar.gz"
      sha256 "fec104d03181a4b7069b01f59ad65af8052e52edb99043c731d37be43cd1ee87"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.6.0/fcg-x86_64-apple-darwin.tar.gz"
      sha256 "30f86af78ca18484c8129ce338e98b471ee6e0e2708ca176dddf0845a0a24685"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.6.0/fcg-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "404463ae0b7a37dbc5eda36d1337cde6114eb18aeeab29396a6d0deb9cc3b5ce"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.6.0/fcg-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea57ceec836f4b8f7c7c70be2eef1e8d9ac9663d0b90ad3fba3208c895a51f8b"
    end
  end

  def install
    bin.install "fcg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fcg --version")
  end
end
