# Homebrew formula for confium-signerd (threshold signing daemon).
#
# Usage:
#   brew tap confium/confium
#   brew install confium-signerd
#   confium-signerd --help

class ConfiumSignerd < Formula
  desc "Confium threshold signing daemon"
  homepage "https://www.confium.org/threshold/"
  url "https://github.com/confium/confium/archive/refs/tags/confium-cli-v0.10.27.tar.gz"
  sha256 "45c2fde040a758adfc68376682a50a0775362cf464884cbd4513b39c58e7965e"
  license "BSD-2-Clause"
  head "https://github.com/confium/confium.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/confium-signerd")
  end

  test do
    # clap prints "Usage:" (capital U) in --help.
    assert_match(/Usage:/, shell_output("#{bin}/confium-signerd --help"))
  end
end
