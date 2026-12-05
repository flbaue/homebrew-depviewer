# Written by scripts/formula.sh in flbaue/depviewer for v0.1.0. Do not edit by hand.
class Depviewer < Formula
  desc "Shows the dependencies of a code base as arcs next to a collapsible tree"
  homepage "https://github.com/flbaue/depviewer"
  version "0.1.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/flbaue/depviewer/releases/download/v0.1.0/depviewer-darwin-arm64"
      sha256 "fd55f47aa0f679428a3ad1766059fcd4ce74110551678f83afb7502477e5fb17"
    end
    on_intel do
      url "https://github.com/flbaue/depviewer/releases/download/v0.1.0/depviewer-darwin-amd64"
      sha256 "5ee17cd20e87d7953159b4aa7c420c5b1064aa689302f5cdf5c59c01480d4e5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flbaue/depviewer/releases/download/v0.1.0/depviewer-linux-arm64"
      sha256 "c3f8cdddcde6644ec3e4c32f4bf5ccddbb66b8d397162a1c36ed039242f02423"
    end
    on_intel do
      url "https://github.com/flbaue/depviewer/releases/download/v0.1.0/depviewer-linux-amd64"
      sha256 "4641bbb20451cd2eae89098458586c43d799b80f9b3495065a16b514a0a07791"
    end
  end

  def install
    bin.install Dir["depviewer-*"].first => "depviewer"
  end

  test do
    assert_equal "v0.1.0", shell_output("#{bin}/depviewer --version").strip
  end
end
