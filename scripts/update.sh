#!/bin/bash
# Writes Formula/vestty.rb for the newest vestty release. The checksums come from that release.
set -euo pipefail
cd "$(dirname "$0")/.."
releases=https://github.com/mjanjic01/vestty/releases

latest="$(curl -fsSLI --retry 3 -o /dev/null -w '%{url_effective}' "$releases/latest")"
version="${latest##*/v}"
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "Unexpected version: $version" >&2; exit 1; }
sums="$(curl -fsSL --retry 3 "$releases/download/v$version/SHA256SUMS")"

sha() {
  local value
  value="$(awk -v name="vestty-$1.tar.gz" '$2 == name { print $1 }' <<<"$sums")"
  [[ "$value" =~ ^[0-9a-f]{64}$ ]] || { echo "No checksum for $1" >&2; exit 1; }
  echo "$value"
}
mac_arm="$(sha darwin-arm64)" mac_intel="$(sha darwin-x64)" linux_arm="$(sha linux-arm64)" linux_intel="$(sha linux-x64)"

cat > Formula/vestty.rb <<RUBY
# scripts/update.sh writes this file. Do not edit it by hand.
class Vestty < Formula
  desc "Draw, write and post to your Vestaboard from the terminal"
  homepage "https://github.com/mjanjic01/vestty"
  license "MIT"

  on_macos do
    on_arm do
      url "$releases/download/v$version/vestty-darwin-arm64.tar.gz"
      sha256 "$mac_arm"
    end
    on_intel do
      url "$releases/download/v$version/vestty-darwin-x64.tar.gz"
      sha256 "$mac_intel"
    end
  end

  on_linux do
    on_arm do
      url "$releases/download/v$version/vestty-linux-arm64.tar.gz"
      sha256 "$linux_arm"
    end
    on_intel do
      url "$releases/download/v$version/vestty-linux-x64.tar.gz"
      sha256 "$linux_intel"
    end
  end

  def install
    bin.install "vestty"
    pkgshare.install "third-party-licenses"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vestty --version")
    assert_match "H E L L O", shell_output("#{bin}/vestty send hello --dry-run")
  end
end
RUBY
echo "Formula/vestty.rb is at version $version"
