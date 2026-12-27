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
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.2/forgecue-v0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "7c0c2309cb905829f5dea79d86a59ed7226c91c16df2bd7cf15ea15a1014d3ff"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.2/forgecue-v0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "e5390afcf64cbfdb897be866d9f8cb5ab04e34b8e7ea913037c70c556a1f19da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.2/forgecue-v0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0bd6ffec428504ab4a3d7c8649935c800289db37868c7d043973b111c45f2073"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.2/forgecue-v0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ab7b85d1a7756f7ff774a2072d26d3070a19842f3ecd196b498e64700afce87f"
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
