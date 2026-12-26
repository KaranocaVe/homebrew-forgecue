class ForgecueCli < Formula
  desc "Cross-platform Git forge notification CLI powered by ForgeCue Core"
  homepage "https://github.com/KaranocaVe/forgecue"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.5.0/forgecue-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "986e0fe3e5d0bd2312615ea102e168f71998e0e7436095095ae980e27fdbc015"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.5.0/forgecue-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "03ba5bdcc02c4bf68d5c7ddcf322c0d13a9ea6a10109ea7cfc27b9575e1c8751"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.5.0/forgecue-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3586da7d468892239fd6f4e6ee8042c46bb084091c2d336f92dc370f95313d6d"
    end
  end

  def install
    bin.install "forgecue"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES.md"
    generate_completions_from_executable(bin/"forgecue", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forgecue --version")
    assert_match "ForgeCueConfig", shell_output("#{bin}/forgecue --config-schema")
    cmd = [
      bin/"forgecue",
      "--data-dir",
      testpath/"data",
      "--config-path",
      testpath/"config.json",
      "--memory-credentials",
      "status",
      "--json",
    ]
    assert_match '"accounts"', shell_output(cmd.join(" "))
  end
end
