# Homebrew formula for confium-signerd (threshold signing daemon).
#
# Usage:
#   brew tap confium/confium
#   brew install confium-signerd
#   confium-signerd --help

class ConfiumSignerd < Formula
  desc "Confium threshold signing daemon"
  homepage "https://www.confium.org/threshold/"
  url "https://github.com/confium/confium/archive/refs/tags/confium-cli-v0.10.21.tar.gz"
  sha256 "aff9b9f5fd80dfcd1f444415f9f3d6e3d1b15dc12a396f9f032a35e2714fe331"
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
