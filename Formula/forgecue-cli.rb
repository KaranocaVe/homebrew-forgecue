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
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.4.1/forgecue-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "3220031bf34b6bbd96f5c7404a5702e55c25ef7e1da857d1b416ba12e1db75c8"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.4.1/forgecue-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "689af157778e8bbb4ee88896219b7aac2bf1fee0a0586defbcdbbbb4f8536182"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.4.1/forgecue-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "df67749492aacb313940b9c55036ce9ae32d44e85357d4c728064d610ed791d5"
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
