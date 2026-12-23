class Fcg < Formula
  desc "Worktree-aware code graph and universal trigram indexer with MCP server"
  homepage "https://github.com/TechDev009/fast-code-graph"
  version "0.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.11.0/fcg-aarch64-apple-darwin.tar.gz"
      sha256 "2f28662ece0c61806fab70be4d84fa8dcc3f7ee562990c10edc977a54b7ce478"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.11.0/fcg-x86_64-apple-darwin.tar.gz"
      sha256 "ffc16ca166f224263996ca67ea7f68dbf52913d750e90aece4636a90f89c44e7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.11.0/fcg-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1f8e636d95488d7c9b5939d6a06c716d10b1db1dd7b939084b1e6d4a3f0846b5"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.11.0/fcg-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5a7583515b1051860f993ebd5224eecca55d8bd71fb9506c9805e3af95bbbe61"
    end
  end

  def install
    bin.install "fcg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fcg --version")
  end
end
