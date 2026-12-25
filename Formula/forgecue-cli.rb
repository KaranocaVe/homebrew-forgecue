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
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.4.0/forgecue-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "157fce95a368561a56070f681ad4c66e577c356718459720942651909b08cd25"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.4.0/forgecue-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "7dffbcc5f3c20837ec23d914c6cb760983262bdd822a6ecb20f41e1f84686d2e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.4.0/forgecue-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e0979e21135d1b322e7ed4822621a0a4c66a859b0a2115938b12afed75137d27"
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
