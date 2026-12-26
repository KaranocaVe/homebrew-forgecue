cask "forgecue" do
  version "0.6.1"
  sha256 "6c77460914d80d9b66d55e18529d9d46120bd7e236bbcbea1f558bc723993b01"

  url "https://github.com/KaranocaVe/forgecue/releases/download/v#{version}/ForgeCue-#{version}-macos.dmg"
  name "ForgeCue"
  desc "Native Git forge notification client powered by Rust"
  homepage "https://github.com/KaranocaVe/forgecue"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "ForgeCue.app"

  uninstall quit: "io.forgecue.app"

  zap trash: [
    "~/Library/Application Support/forgecue",
    "~/Library/Application Support/io.forgecue.app",
    "~/Library/Application Support/io.forgecue.ForgeCue",
    "~/Library/Caches/io.forgecue.app",
    "~/Library/Preferences/io.forgecue.app.plist",
    "~/Library/Saved Application State/io.forgecue.app.savedState",
  ]

  caveats <<~EOS
    ForgeCue.app is currently ad-hoc signed. If macOS Gatekeeper warns on first launch, run:
      xattr -dr com.apple.quarantine /Applications/ForgeCue.app

    To also install the standalone CLI (`forgecue`), run:
      brew install karanocave/forgecue/forgecue-cli
  EOS
end
