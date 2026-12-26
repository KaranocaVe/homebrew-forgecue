#!/usr/bin/env bash
set -euo pipefail

# Synchronizes Casks/forgecue.rb and Formula/forgecue-cli.rb from an upstream
# KaranocaVe/forgecue GitHub Release's SHA256SUMS.txt.
#
# Usage:
#   ./scripts/update-forgecue.sh            # uses latest published release
#   ./scripts/update-forgecue.sh v0.3.1     # uses explicit tag

REPO="KaranocaVe/forgecue"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"

if [[ $# -ge 1 && -n "$1" ]]
then
  TAG="$1"
else
  CURL_AUTH=()
  if [[ -n "${GITHUB_TOKEN:-}" ]]
  then
    CURL_AUTH=(-H "Authorization: Bearer ${GITHUB_TOKEN}")
  fi
  TAG="$(curl -fsSL -H "Accept: application/vnd.github+json" "${CURL_AUTH[@]+"${CURL_AUTH[@]}"}" "https://api.github.com/repos/${REPO}/releases/latest" |
    python3 -c 'import sys, json; print(json.load(sys.stdin)["tag_name"])')"
fi

VERSION="${TAG#v}"
if [[ ! "${VERSION}" =~ ^[0-9]+\.[0-9]+\.[0-9]+([.-][0-9A-Za-z.]+)?$ ]]
then
  echo "Invalid release version derived from tag '${TAG}'" >&2
  exit 1
fi

SUMS_URL="https://github.com/${REPO}/releases/download/${TAG}/SHA256SUMS.txt"
TMP_SUMS="$(mktemp)"
trap 'rm -f "$TMP_SUMS"' EXIT

echo "==> Fetching ${SUMS_URL}"
curl -fsSL "${SUMS_URL}" -o "${TMP_SUMS}"

extract_sha()
{
  local asset="$1"
  local var_name="$2"
  local sha
  sha="$(awk -v target="${asset}" '$2 == target || $2 == "*" target { print $1; exit }' "${TMP_SUMS}")"
  if [[ ! "${sha}" =~ ^[0-9a-f]{64}$ ]]
  then
    echo "Failed to find valid SHA-256 for asset '${asset}' in SHA256SUMS.txt" >&2
    exit 1
  fi
  printf -v "${var_name}" '%s' "${sha}"
}

DMG_SHA=""
CLI_MAC_ARM_SHA=""
CLI_MAC_X64_SHA=""
CLI_LINUX_X64_SHA=""
CLI_LINUX_ARM_SHA=""

extract_sha "ForgeCue-${VERSION}-macos.dmg" DMG_SHA
extract_sha "forgecue-${TAG}-aarch64-apple-darwin.tar.gz" CLI_MAC_ARM_SHA
extract_sha "forgecue-${TAG}-x86_64-apple-darwin.tar.gz" CLI_MAC_X64_SHA
extract_sha "forgecue-${TAG}-x86_64-unknown-linux-gnu.tar.gz" CLI_LINUX_X64_SHA
extract_sha "forgecue-${TAG}-aarch64-unknown-linux-gnu.tar.gz" CLI_LINUX_ARM_SHA

mkdir -p "${ROOT_DIR}/Casks" "${ROOT_DIR}/Formula"

cat >"${ROOT_DIR}/Casks/forgecue.rb" <<EOF
cask "forgecue" do
  version "${VERSION}"
  sha256 "${DMG_SHA}"

  url "https://github.com/${REPO}/releases/download/v#{version}/ForgeCue-#{version}-macos.dmg"
  name "ForgeCue"
  desc "Native Git forge notification client powered by Rust"
  homepage "https://github.com/${REPO}"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "ForgeCue.app"

  uninstall quit: "io.forgecue.app"

  zap trash: [
    "~/Library/Application Support/forgecue",
    "~/Library/Application Support/io.forgecue.app",
    "~/Library/Application Support/io.forgecue.ForgeCue",
    "~/Library/Caches/io.forgecue.app",
    "~/Library/Preferences/io.forgecue.app.plist",
    "~/Library/Saved Application State/io.forgecue.app.savedState",
  ]

  caveats <<~EOS
    ForgeCue.app is currently ad-hoc signed. If macOS Gatekeeper warns on first launch, run:
      xattr -dr com.apple.quarantine /Applications/ForgeCue.app

    To also install the standalone CLI (\`forgecue\`), run:
      brew install karanocave/forgecue/forgecue-cli
  EOS
end
EOF

cat >"${ROOT_DIR}/Formula/forgecue-cli.rb" <<EOF
class ForgecueCli < Formula
  desc "Cross-platform Git forge notification CLI powered by ForgeCue Core"
  homepage "https://github.com/${REPO}"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/${REPO}/releases/download/v${VERSION}/forgecue-v${VERSION}-aarch64-apple-darwin.tar.gz"
      sha256 "${CLI_MAC_ARM_SHA}"
    end
    on_intel do
      url "https://github.com/${REPO}/releases/download/v${VERSION}/forgecue-v${VERSION}-x86_64-apple-darwin.tar.gz"
      sha256 "${CLI_MAC_X64_SHA}"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/${REPO}/releases/download/v${VERSION}/forgecue-v${VERSION}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "${CLI_LINUX_ARM_SHA}"
    end
    on_intel do
      url "https://github.com/${REPO}/releases/download/v${VERSION}/forgecue-v${VERSION}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "${CLI_LINUX_X64_SHA}"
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
EOF

echo "==> Updated Casks/forgecue.rb and Formula/forgecue-cli.rb to v${VERSION}"
