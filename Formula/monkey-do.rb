class MonkeyDo < Formula
  desc "Local worker, MCP server, and HTTP+SSE daemon for Infinite Monkeys"
  homepage "https://github.com/phin-tech/infinite-monkeys"
  url "https://github.com/phin-tech/infinite-monkeys/releases/download/v0.2.1/monkey-do-v0.2.1-macos-arm64.tar.gz"
  version "0.2.1"
  sha256 "c12b786c6f15b6bf30cf6c4753b4351732fe5b1c5fbf4137c5436291eb06bb4a"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "monkey-do"
  end

  def caveats
    <<~EOS
      To run the local daemon at login via launchd:
        monkey-do service install

      To install the macOS desktop app:
        brew install --cask phin-tech/tap/infinite-monkeys
    EOS
  end

  test do
    assert_match "monkey-do", shell_output("#{bin}/monkey-do --version")
  end
end
