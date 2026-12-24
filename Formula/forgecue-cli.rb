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
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.3.1/forgecue-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "ef990da2b9e5b9c04367e359ef49900e5c1efed18e4c9c457a73f677927a295f"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.3.1/forgecue-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "a72631d2bf20b43d86825e4102cbb8efd11c8a73ebcf2f7fdebcc1ac123fab70"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.3.1/forgecue-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e79d48060af6d2cfd08da9f1de22486610f1586feddbc77b985b7596ff1fa77a"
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
