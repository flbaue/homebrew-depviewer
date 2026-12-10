# Written by scripts/formula.sh in flbaue/depviewer for v0.4.0. Do not edit by hand.
class Depviewer < Formula
  desc "Shows the dependencies of a code base as arcs next to a collapsible tree"
  homepage "https://github.com/flbaue/depviewer"
  version "0.4.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/flbaue/depviewer/releases/download/v0.4.0/depviewer-darwin-arm64"
      sha256 "c3a4bacaa1d945d7b3f43eee73c02607397b31417960863eeedb2afb73627f3f"
    end
    on_intel do
      url "https://github.com/flbaue/depviewer/releases/download/v0.4.0/depviewer-darwin-amd64"
      sha256 "842c63269adff26aa080c43e4ad974d7613d4d6a9f13abedb37bf8559a622fe3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flbaue/depviewer/releases/download/v0.4.0/depviewer-linux-arm64"
      sha256 "c8bb609f7cf66f9f2e1b0cab1cd119d2c6e61e7f9e47f2c9d7900592f5e617ec"
    end
    on_intel do
      url "https://github.com/flbaue/depviewer/releases/download/v0.4.0/depviewer-linux-amd64"
      sha256 "186b556467db6c868d2eb5418229b3b4823187b04c86f9458e87e81114a0870a"
    end
  end

  def install
    bin.install Dir["depviewer-*"].first => "depviewer"
  end

  test do
    assert_equal "v0.4.0", shell_output("#{bin}/depviewer --version").strip
  end
end
