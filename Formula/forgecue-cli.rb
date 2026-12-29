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
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.4/forgecue-v0.6.4-aarch64-apple-darwin.tar.gz"
      sha256 "a7380b9ff2acf9be28c1e14a5f9dc44db9c60259b51afe2974b85d583de7b0c0"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.4/forgecue-v0.6.4-x86_64-apple-darwin.tar.gz"
      sha256 "4fbc71e59bc6c29b79d386f01fb05540f4336caa8b285dc58397434071fe092f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.4/forgecue-v0.6.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9580c82c7dc43ab58ab80958baec89646022eacda3d5b0bc3213c2e216af4d01"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.4/forgecue-v0.6.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f6547f12630c23bce4d97f2b91da37ed8b6de9736eeaa7f3e694aa7f75f47d8"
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
