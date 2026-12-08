# Written by scripts/formula.sh in flbaue/depviewer for v0.2.0. Do not edit by hand.
class Depviewer < Formula
  desc "Shows the dependencies of a code base as arcs next to a collapsible tree"
  homepage "https://github.com/flbaue/depviewer"
  version "0.2.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/flbaue/depviewer/releases/download/v0.2.0/depviewer-darwin-arm64"
      sha256 "2550dada904667b69f3ba6c034015b98df3e3fca3ac3dfb033a53e455970a429"
    end
    on_intel do
      url "https://github.com/flbaue/depviewer/releases/download/v0.2.0/depviewer-darwin-amd64"
      sha256 "22abafa742b2ad7f7c3086cd7ce7afc655c3d5bb639e3fec36a2217a993bbae6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flbaue/depviewer/releases/download/v0.2.0/depviewer-linux-arm64"
      sha256 "3a06c6ef21d65f053fed0f6188e3f6098124709fca477aa62e9517cbbda213e8"
    end
    on_intel do
      url "https://github.com/flbaue/depviewer/releases/download/v0.2.0/depviewer-linux-amd64"
      sha256 "0cb271047c980cbbb594af246676bbb09c9e8b20c96ce6945aa80d29f63de5d7"
    end
  end

  def install
    bin.install Dir["depviewer-*"].first => "depviewer"
  end

  test do
    assert_equal "v0.2.0", shell_output("#{bin}/depviewer --version").strip
  end
end
