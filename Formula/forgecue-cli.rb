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
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.3/forgecue-v0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "6b6836e47b442fc9bbf8d29626db438d7cc41f99e44ba62c5dc2e515d796b082"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.3/forgecue-v0.6.3-x86_64-apple-darwin.tar.gz"
      sha256 "d23eaab636e4e186caf3e4542f8a36e18d8a5151eec33e1832b91a1415ac2aeb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.3/forgecue-v0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed5ebf6b0bd3fc7c30f28631697c69757dc3365c7f2ec720a992342b8a7d22c7"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.3/forgecue-v0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3dd808b93b007147666c0cb1b4c1b323b36b77546f034878bf6379713523261b"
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
