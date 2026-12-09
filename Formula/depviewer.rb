# Written by scripts/formula.sh in flbaue/depviewer for v0.3.0. Do not edit by hand.
class Depviewer < Formula
  desc "Shows the dependencies of a code base as arcs next to a collapsible tree"
  homepage "https://github.com/flbaue/depviewer"
  version "0.3.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/flbaue/depviewer/releases/download/v0.3.0/depviewer-darwin-arm64"
      sha256 "75506278f38d37ac3b3327acec3756705accb9ea6e0917834cbd26f5d6cf5414"
    end
    on_intel do
      url "https://github.com/flbaue/depviewer/releases/download/v0.3.0/depviewer-darwin-amd64"
      sha256 "ed011d84527590455660ffcc5ae559172e7aaec98eb078b98cf6ab06d285f2f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flbaue/depviewer/releases/download/v0.3.0/depviewer-linux-arm64"
      sha256 "1fc1a24fcbda5a80f8173666887d86227e9c821c35797497a23d6f8ae3ff2ed4"
    end
    on_intel do
      url "https://github.com/flbaue/depviewer/releases/download/v0.3.0/depviewer-linux-amd64"
      sha256 "9e48bddbe2fe9a2a9d3263cbb4164d524b4acd19c2d02210030e5763c7ec1998"
    end
  end

  def install
    bin.install Dir["depviewer-*"].first => "depviewer"
  end

  test do
    assert_equal "v0.3.0", shell_output("#{bin}/depviewer --version").strip
  end
end
