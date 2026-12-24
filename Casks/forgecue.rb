cask "forgecue" do
  version "0.3.0"
  sha256 "9f07bd7048646b5f7aacfd5b0cb5f23309b2231ae43b8b5d420e2d1c24472a79"

  url "https://github.com/KaranocaVe/forgecue/releases/download/v#{version}/ForgeCue-#{version}-macos.dmg"
  name "ForgeCue"
  desc "Cross-platform Git forge notification client with native macOS interface"
  homepage "https://github.com/KaranocaVe/forgecue"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sequoia"

  app "ForgeCue.app"

  uninstall quit: "com.forgecue.app"

  zap trash: [
    "~/Library/Application Support/com.forgecue.app",
    "~/Library/Application Support/forgecue",
    "~/Library/Caches/com.forgecue.app",
    "~/Library/Preferences/com.forgecue.app.plist",
    "~/Library/Saved Application State/com.forgecue.app.savedState",
  ]

  caveats <<~EOS
    ForgeCue.app is currently ad-hoc signed. If macOS Gatekeeper warns on first launch, run:
      xattr -dr com.apple.quarantine /Applications/ForgeCue.app

    To also install the standalone CLI (`forgecue`), run:
      brew install karanocave/forgecue/forgecue-cli
  EOS
end
