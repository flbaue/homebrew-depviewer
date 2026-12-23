# Written by scripts/formula.sh in flbaue/depviewer for v0.5.0. Do not edit by hand.
class Depviewer < Formula
  desc "Shows the dependencies of a code base as arcs next to a collapsible tree"
  homepage "https://github.com/flbaue/depviewer"
  version "0.5.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/flbaue/depviewer/releases/download/v0.5.0/depviewer-darwin-arm64"
      sha256 "d6e57f86df31040b239a01d27d0379ea3f46ffc3608abca81ab0e0da3a3fdeef"
    end
    on_intel do
      url "https://github.com/flbaue/depviewer/releases/download/v0.5.0/depviewer-darwin-amd64"
      sha256 "799d2c8e846f809dd4bfb5a4d131215574d81a853a03ffa2457e0086b14fabd0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flbaue/depviewer/releases/download/v0.5.0/depviewer-linux-arm64"
      sha256 "a869860e6189cf1af68c3895ef9047574af5e16d35003f16098119d99a5872f4"
    end
    on_intel do
      url "https://github.com/flbaue/depviewer/releases/download/v0.5.0/depviewer-linux-amd64"
      sha256 "3880d60959f324b0820ca44d0e6e8888340b5e0ff7a8c85d24502b0de39f65f2"
    end
  end

  def install
    bin.install Dir["depviewer-*"].first => "depviewer"
  end

  test do
    assert_equal "v0.5.0", shell_output("#{bin}/depviewer --version").strip
  end
end
