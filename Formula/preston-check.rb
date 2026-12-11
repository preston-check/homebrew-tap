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
  url "https://github.com/preston-check/preston-check/releases/download/v1.8.571/preston-check-1.8.571.tar.gz"
  sha256 "8af462874db65b621e8e523ceb61a1e9c4600e73a343b3c9005ca55caefabd76"
  license "Apache-2.0"
  version "1.8.571"

  bottle do
    root_url "https://github.com/preston-check/preston-check/releases/download/v1.8.571"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "59ba9914c4f5bc71e31723c87cb4527469a259ecf177c20d3f4fb5e680cb3aa4"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "000279130f3d222847ea014aae211fdaa4121be50a267ee0a726689835fc577b"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "67242cc3b721adc9bdaf6c99bf8686aed2a12f07d6352ecb9483bb79f3d1c168"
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
