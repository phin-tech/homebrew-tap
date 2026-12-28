cask "infinite-monkeys" do
  version "0.2.1"
  sha256 "af2617d13157cf1327d810715e228fad3632921c6e03c34c9caa54b03f7af753"

  url "https://github.com/phin-tech/infinite-monkeys/releases/download/v#{version}/Infinite-Monkeys-v#{version}-macos-arm64.zip"
  name "Infinite Monkeys"
  desc "Local-first orchestration control plane for AI coding agents"
  homepage "https://github.com/phin-tech/infinite-monkeys"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Infinite Monkeys.app"

  zap trash: [
    "~/Library/Preferences/tech.phin.monkeys-desktop.plist",
    "~/Library/Saved Application State/tech.phin.monkeys-desktop.savedState",
  ]
end
