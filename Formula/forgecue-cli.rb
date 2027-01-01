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
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.5/forgecue-v0.6.5-aarch64-apple-darwin.tar.gz"
      sha256 "eeb057350c42ce57073a1edfb09bf2eac3cdffa43150f26c39c830a53f110eaa"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.5/forgecue-v0.6.5-x86_64-apple-darwin.tar.gz"
      sha256 "9f52fcd8075825881d37ddaba9c6122af3e57dfa997bda94f29095ebf6fee622"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.5/forgecue-v0.6.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1be532b5e29588879edadf0b1ea26316e7ec2a818bda9299bb6294298c56788a"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.5/forgecue-v0.6.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2e8e413957be0de7610728d8f0015381acd72ae310d4d00c8faf7d8d0f99775d"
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
