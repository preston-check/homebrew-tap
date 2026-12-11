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
  url "https://github.com/preston-check/preston-check/releases/download/v1.8.570/preston-check-1.8.570.tar.gz"
  sha256 "5299e7c5e915c79436d81111547ac85a3124c84030e5571c7772a78d1644f8a7"
  license "Apache-2.0"
  version "1.8.570"

  bottle do
    root_url "https://github.com/preston-check/preston-check/releases/download/v1.8.570"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "fe899b015540987bd421c33b3d90e3365a0e766d3808c9ad1cf0c2b5d5a8d7f1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2104313937fbcb3bf117176313c5ecb3b2d043bb88c663ed08c240d6cc307c7d"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "1369310d63b7ed26be221265432101d08261b2166a68da87e20f667884f9c1b7"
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
