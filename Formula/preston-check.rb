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
  url "https://github.com/preston-check/preston-check/releases/download/v1.8.564/preston-check-1.8.564.tar.gz"
  sha256 "cd8688c4889717c21559d8f6410d9046bf3ecdd33090e5ca4dc7ff5c460d43e2"
  license "Apache-2.0"
  version "1.8.564"

  bottle do
    root_url "https://github.com/preston-check/preston-check/releases/download/v1.8.564"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "feab629d73e11f19a656d7317632ddff2f79099da0777e4ea5289794d18c71ac"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "90f20a9b1a9da830b6ca6c33dbf3c7943fc5127de535aacf58669fa44d4bef13"
    sha256 cellar: :any_skip_relocation, x86_64_linux:  "eb26fd08c9ce10d37ef8bbceef3981bdb2db1d1a31be6d2aaa8c36c09f52cae6"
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
