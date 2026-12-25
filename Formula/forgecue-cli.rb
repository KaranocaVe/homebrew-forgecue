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
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.4.2/forgecue-v0.4.2-aarch64-apple-darwin.tar.gz"
      sha256 "86d3ecd6e87970cbc801daf87f4c4c5944b9173951e191682428995a260dd510"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.4.2/forgecue-v0.4.2-x86_64-apple-darwin.tar.gz"
      sha256 "220e125c8be4093a034bc5091f1340753c3d8b1efa36d3c2eacf0425348458d4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.4.2/forgecue-v0.4.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0d5d48fcfb908ca25f67b00f40cf0b0ba00949a251acfe667af8ca351906b185"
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
