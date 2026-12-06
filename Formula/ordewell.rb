# The Homebrew formula for the command line tool, rendered by
# scripts/render-package-manifests.mjs from a release's version and SHA256SUMS
# and pushed to ordewell/homebrew-tap as Formula/ordewell.rb (ADR-0065). Do not
# edit the tap's copy by hand: the next release replaces it. The desktop app is
# the cask, ordewell-desktop.rb.tmpl.
#
# There is no `version` line: Homebrew scans the version from the archive URLs
# (ordewell-<x.y.z>-<os>-<arch>.tar.gz), and brew audit flags an explicit one as
# redundant. For the same reason the URLs spell the version out instead of
# interpolating `version`, which a formula without that line does not have yet
# while its class body is read. `livecheck` comes before the platform blocks,
# which is the order brew audit asks for.
#
# Each platform downloads the release's versioned archive, which holds one
# executable, `ordewell`: the same file the one-line installer and the
# Release's fixed-name copy carry.
class Ordewell < Formula
  desc "Turn one goal into an ordered plan of coding-agent tasks"
  homepage "https://ordewell.ai/"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.10/ordewell-0.15.10-darwin-arm64.tar.gz"
      sha256 "f5d19a34d8487715e40c8fd62f5ebdd9df9433ac357614fc616cd40a57802135"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.10/ordewell-0.15.10-darwin-x64.tar.gz"
      sha256 "980002a337cc1b39e5e06a185c6105ff8105b9e910efd025707ac7a1663e5635"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.10/ordewell-0.15.10-linux-arm64.tar.gz"
      sha256 "ad2374fc3012d86a3324401b0804aa85bfbb318fed54589910dc7ee37262128d"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.10/ordewell-0.15.10-linux-x64.tar.gz"
      sha256 "d0b91257a4853d0889cf31d6fda83ef9c264b4122682561b059de9c175cd2769"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
