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
  url "https://github.com/preston-check/preston-check/releases/download/v1.8.563/preston-check-1.8.563.tar.gz"
  sha256 "60076d26abdffae8006d400e798dc9324c1d98c59820a46578c3360158aeba3c"
  license "Apache-2.0"
  version "1.8.563"

  bottle do
    root_url "https://github.com/preston-check/preston-check/releases/download/v1.8.563"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "82c50dee9c6519a919ffd4e708f5505985c340ee1c04f81f7f4fe4a908ad31d1"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "4665385216bce1c336e0157962d8e3d23dc1ce020c9e635641368a70c51edcbc"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "1ddc865ceb0e97e20a5ec58371046f5a7c1d6252737d582da2a834a3e4fab43f"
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
