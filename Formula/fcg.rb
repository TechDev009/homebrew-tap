class Fcg < Formula
  desc "Worktree-aware code graph and universal trigram indexer with MCP server"
  homepage "https://github.com/TechDev009/fast-code-graph"
  version "0.14.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.14.0/fcg-aarch64-apple-darwin.tar.gz"
      sha256 "1fb039bb91821dabf1c890061be2f4571f6203c888940da02dae034193b62ebf"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.14.0/fcg-x86_64-apple-darwin.tar.gz"
      sha256 "73288169a10ccd886cf52329b2956f06b31eccf624d2af4d6beb712d809c48a0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.14.0/fcg-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1351c995a16c3ca54b6b53393f32ddb085c92c37b3ff58b6bec3fc1e139bbea1"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.14.0/fcg-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f80a1e62d1555b4b17d47337e5921bff590c54bc7bc2e2de17030a06edfb3825"
    end
  end

  def install
    bin.install "fcg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fcg --version")
  end
end
