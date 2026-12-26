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
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.1/forgecue-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "b83b61821ded08b8833b4d875711fbb045fe1d7d7c2c1e8387126910a41367a2"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.1/forgecue-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "0cb1116d20f22983f0efbd761dfea9cfdf69e9b6421817edaebefebecb353c1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.1/forgecue-v0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea8c9b6bc6dddde4811833162a7d9224a454dbf4ba1a48fc1164f1601831cac6"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.1/forgecue-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "70d7427b28bae336091a66692e366cc8b3cc7b5a7661feebc11ab5b18e1143c4"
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
