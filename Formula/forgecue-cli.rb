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
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.5.1/forgecue-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "9ffe599fcbde96d19591c24ccadf03f47e2cc73550bebc2db786916f9ec27fbd"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.5.1/forgecue-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "ae178dfdb5cb4411710d11d1125f97b1c85b137a737647ad35b92e978d4276dd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.5.1/forgecue-v0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "932d8f46e66c07fc1140c2f88ebafb9f095498507e8f54b9b599c6ebb73aee0c"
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
