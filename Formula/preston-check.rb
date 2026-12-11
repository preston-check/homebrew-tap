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
  url "https://github.com/preston-check/preston-check/releases/download/v1.8.567/preston-check-1.8.567.tar.gz"
  sha256 "60d40eae076a8b3abe3cd1e38d775a095357b450787ae9ae39d1f88f93366544"
  license "Apache-2.0"
  version "1.8.567"

  bottle do
    root_url "https://github.com/preston-check/preston-check/releases/download/v1.8.567"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "6987b48a2bfe096bc16eb9966276417a52672b4c2622576a8e43aab632ae1bd3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "fb6ebe4691e343182974b8c9d3b61ed7e66ece53edf23befdc94d0123c243892"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "760bb9765c152f65dc44deeeb042d654354129233cbf61f71ee2290d9b80f11c"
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
