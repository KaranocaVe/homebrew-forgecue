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
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.5.2/forgecue-v0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "8121e2b1c8ddd4f4d27a87b11bcbe0a99f86353aacbd4745e7e75d70f71d8778"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.5.2/forgecue-v0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "01f404b9ebcb6553ba191536af3de279ef841a92b1e3f44ef0565a0b3a7b2afc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.5.2/forgecue-v0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "70736f5665d39087df8ea098b7d323a34579a6a201d0ac12c8b4a6ca32b58ab0"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.5.2/forgecue-v0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "abbfb269cb6263e5162ad811fb3c1eabdb4f39ee785975873a895dbe848a7cae"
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
