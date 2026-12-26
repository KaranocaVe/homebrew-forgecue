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
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.0/forgecue-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "f87e601adb31a77a7e662c37e016fc660985ba35c09651c91081a7e2691e5a80"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.0/forgecue-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "2e7bce30cff034b1ce664c2e273959b6220878d6f19c7adae98f49f661c8dba8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.0/forgecue-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7f03db661c02198c51dbc733e907070d2c058b5e554f00c8c74b3485751b8a7e"
    end
    on_intel do
      url "https://github.com/KaranocaVe/forgecue/releases/download/v0.6.0/forgecue-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7b26efd0efdfe1a5fd6c810b96ad1f1611e621a44aa473d6dd28294e440e74d1"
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
