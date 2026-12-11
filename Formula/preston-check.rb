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
  url "https://github.com/preston-check/preston-check/releases/download/v1.8.573/preston-check-1.8.573.tar.gz"
  sha256 "fc027b8ce9ab1ef9045a98392b77a7a8e5fc8ffb29c550bdbd0d8902373d46d0"
  license "Apache-2.0"
  version "1.8.573"

  bottle do
    root_url "https://github.com/preston-check/preston-check/releases/download/v1.8.573"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "630823baa6e34ab9a686b1660c2ea3df0fb0a0f0696a2827078b7dd061660cb0"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "cca867e7b9806fff573cf71bf4a88088be853d7f6c773bb2dc4f08d920557f7f"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "e9f2ac30edf59093c9cf60adb9d74f18009b5ad101c8b8c7aeb8a5903d631b44"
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
