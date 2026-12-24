class ForgecueCli < Formula
  desc "Cross-platform Git forge notification CLI powered by ForgeCue Core"
  homepage "https://github.com/KaranocaVe/forgecue"
  version "0.3.0"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v#{version}/forgecue-v#{version}-aarch64-apple-darwin.tar.gz"
      sha256 "43def8424074a2b137ebf7e4665e1434dc31b063b66b0eade71520e1d2cc0cee"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v#{version}/forgecue-v#{version}-x86_64-apple-darwin.tar.gz"
      sha256 "b98f1bf63e4106397b96f54aa9b148d9566e25fb7746f39b762672113a796d41"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v#{version}/forgecue-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fc687a23ac53efc94d11ac154545612095ba2200fcd1312b156b808b8921320e"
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
