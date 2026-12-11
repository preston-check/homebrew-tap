# Homebrew formula for Preston-Check
#
# Tap setup (one-time):
#   brew tap preston-check/tap
#
# Install:
#   brew install preston-check
#
# The version, URL, SHA256, and bottle block are updated by the release
# pipeline on each tagged release.

class PrestonCheck < Formula
  desc "Pre-deployment security audit for fintech and financial systems"
  homepage "https://preston-check.com"
  url "https://github.com/preston-check/preston-check/releases/download/v1.8.569/preston-check-1.8.569.tar.gz"
  sha256 "0a0d9c9275c5417e13c9887b9ed50f5fa9c142002eb6b352a2a354d51e8b4c37"
  license "Apache-2.0"
  version "1.8.569"

  bottle do
    root_url "https://github.com/preston-check/preston-check/releases/download/v1.8.569"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "35563d9b8b21b698a7251f500db7be6cae5ecdf35dc6c50b369a1f80711c434e"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "5a2713ae396a3bb392d414b4978c0a265ff28c1d61144c18b263ce548887f9b7"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "354d354aee3780b6e357b40996bcbb0ff9b54e24a9b2cb42872b7b124b0b4cc5"
  end



























































































































































































































































































































































































































































































































































  depends_on "bash"
  depends_on "gawk"
  depends_on "grep"
  depends_on "coreutils"
  uses_from_macos "openssl"

  def install
    libexec.install Dir["*"]
    {
      "preston-check"               => "preston-check.sh",
      "preston-check-issue-license" => "tools/issue-license.sh",
      "preston-check-setup-key"     => "tools/setup-signing-key.sh",
    }.each do |bin_name, script|
      (bin/bin_name).write <<~SH
        #!/bin/bash
        DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
        exec "$DIR/../libexec/#{script}" "$@"
      SH
      chmod 0755, bin/bin_name
    end
  end

  def caveats
    <<~EOS
      Preston-Check is installed. Free tier runs without any setup.

      To run a scan in the current directory:
        preston-check

      To run with a specific config:
        preston-check --config /path/to/myapp.yml

      For Pro/Enterprise tier, install your license at:
        ~/.preston-check/license

      If brew install fails (e.g. on a beta macOS without a bottle yet):
        curl -fsSL https://github.com/preston-check/preston-check/releases/latest/download/install.sh | sh

      Documentation: https://preston-check.com
    EOS
  end

  test do
    assert_match "PRESTON-CHECK", shell_output("#{bin}/preston-check --help")
  end
end
