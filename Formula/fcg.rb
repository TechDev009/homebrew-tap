class Fcg < Formula
  desc "Fast, lock-free, worktree-aware code graph and universal trigram indexer with MCP stdio server"
  homepage "https://github.com/TechDev009/fast-code-graph"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.1.0/fcg-aarch64-apple-darwin.tar.gz"
      sha256 "3aa615bd512641430eefcbdf89a0858e5ded204fdc045f1d97bd824a012ee0d3"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.1.0/fcg-x86_64-apple-darwin.tar.gz"
      sha256 "b66fdc9225486eff1e46cba067061d1014da867d9e6091a12fbf057c12b325d0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.1.0/fcg-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a281c9b3509e6bd3e8c0c948fa1a76654a150d72a29822bcd5642808321fa50b"
    else
      url "https://github.com/TechDev009/fast-code-graph/releases/download/v0.1.0/fcg-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fbcfd988819252471b433c71ad9610849219eb809baeaccbb533e98f0dee1dc9"
    end
  end

  def install
    bin.install "fcg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fcg --version")
  end
end
