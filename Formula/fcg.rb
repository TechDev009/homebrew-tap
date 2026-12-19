class Fcg < Formula
  desc "Worktree-aware code graph and universal trigram indexer with MCP server"
  homepage "https://github.com/TechDev009/fast-code-graph"
  version "0.6.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.6.1/fcg-aarch64-apple-darwin.tar.gz"
      sha256 "d8dbb29a19eb6d49a1ecaa333a522b521d9f772941adcd6eca1e96ea062473b5"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.6.1/fcg-x86_64-apple-darwin.tar.gz"
      sha256 "76cf01d08217cdf25d9d184ef2d1bb4d2a390124cf6cc635eb69a6386f4eb3bb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.6.1/fcg-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c816ed1430872904ecdcd9ab1f8ca9ed6e5066b2e546929384a4c4974dd0ea75"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.6.1/fcg-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7b31ff127e8bd90e091399cf194b5cd1ac953e980e98d7230812c270c9c26dd1"
    end
  end

  def install
    bin.install "fcg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fcg --version")
  end
end
