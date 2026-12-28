cask "infinite-monkeys" do
  version "0.2.3"
  sha256 "ea803cdfd8c290b2c21ac41b4678ba0b069aa65f576395be15ccd1f646f994a5"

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
  binary "#{appdir}/Infinite Monkeys.app/Contents/Helpers/monkey-do", target: "monkey-do"

  zap trash: [
    "~/Library/Preferences/tech.phin.monkeys-desktop.plist",
    "~/Library/Saved Application State/tech.phin.monkeys-desktop.savedState",
  ]
end
