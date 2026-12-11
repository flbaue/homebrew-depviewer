# Written by scripts/formula.sh in flbaue/depviewer for v0.4.1. Do not edit by hand.
class Depviewer < Formula
  desc "Shows the dependencies of a code base as arcs next to a collapsible tree"
  homepage "https://github.com/flbaue/depviewer"
  version "0.4.1"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/flbaue/depviewer/releases/download/v0.4.1/depviewer-darwin-arm64"
      sha256 "27c3a98516ac2bbe3fe58f6d86e84f94933995d8ac2a942cc4f36d30a0435d64"
    end
    on_intel do
      url "https://github.com/flbaue/depviewer/releases/download/v0.4.1/depviewer-darwin-amd64"
      sha256 "9501cfeae2dc86639487de5a32eef24459a08afc96bb9b40dac9d1799dcb7cb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flbaue/depviewer/releases/download/v0.4.1/depviewer-linux-arm64"
      sha256 "e2e643d32850710624f937665c93fe3d37074beaffcf7b19416b764a0bbf1f19"
    end
    on_intel do
      url "https://github.com/flbaue/depviewer/releases/download/v0.4.1/depviewer-linux-amd64"
      sha256 "e9b7eea5abaa4342169510f9e77fc63acb35430ec861c30a84c8ad69d6bfedad"
    end
  end

  def install
    bin.install Dir["depviewer-*"].first => "depviewer"
  end

  test do
    assert_equal "v0.4.1", shell_output("#{bin}/depviewer --version").strip
  end
end
