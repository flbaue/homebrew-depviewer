# Written by scripts/formula.sh in flbaue/depviewer for v0.6.0. Do not edit by hand.
class Depviewer < Formula
  desc "Shows the dependencies of a code base as arcs next to a collapsible tree"
  homepage "https://github.com/flbaue/depviewer"
  version "0.6.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/flbaue/depviewer/releases/download/v0.6.0/depviewer-darwin-arm64"
      sha256 "c05dd9cd4b027add4ca8a397fcd92513961e7e8fdcfefe8d5c10abbab2a4ebc4"
    end
    on_intel do
      url "https://github.com/flbaue/depviewer/releases/download/v0.6.0/depviewer-darwin-amd64"
      sha256 "01ab8df9e48038d2534b54ba3f1d75df5df441c949f878c38c8411264e8fd0ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flbaue/depviewer/releases/download/v0.6.0/depviewer-linux-arm64"
      sha256 "2031ce0e5d51a8242cedec10186e47622a17dab97df5ded95412884a07f55245"
    end
    on_intel do
      url "https://github.com/flbaue/depviewer/releases/download/v0.6.0/depviewer-linux-amd64"
      sha256 "5c1c7398a4a1e617806a564dc1a1e9a4404956e030f6235c8ff51bd094834360"
    end
  end

  def install
    bin.install Dir["depviewer-*"].first => "depviewer"
  end

  test do
    assert_equal "v0.6.0", shell_output("#{bin}/depviewer --version").strip
  end
end
