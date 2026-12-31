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
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.3/ordewell-0.20.3-darwin-arm64.tar.gz"
      sha256 "fad44d744ca7280122f927c270f83a8281eee223e4d5db26aebb0f915231b67e"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.3/ordewell-0.20.3-darwin-x64.tar.gz"
      sha256 "1faf89841480b2c6f52f3d84dd8fe812416fe376ed453d25ff6356f15f8cb762"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.3/ordewell-0.20.3-linux-arm64.tar.gz"
      sha256 "87db9c89241a550bb301fafafdfc0e4be9e3b957ad4c433fe25b44e97ba4844e"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.3/ordewell-0.20.3-linux-x64.tar.gz"
      sha256 "c6f99ad7dcb1c40cc0c81345483193807c5e2a3925c021fd136f6b6c59168c7c"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
