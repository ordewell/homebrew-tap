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
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.10/ordewell-0.17.10-darwin-arm64.tar.gz"
      sha256 "97e80fed8f06338c8309345750bd44542336932a66a99d4d57354168bfa75326"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.10/ordewell-0.17.10-darwin-x64.tar.gz"
      sha256 "da2876f954c9ec2b6e24e7120e528e86d0e7ba045843045007c6ecac97f058bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.10/ordewell-0.17.10-linux-arm64.tar.gz"
      sha256 "0972a0d2d9f114ab01767b45ca34611c7d5cbb0be71eb691116ffd3dbedf6ef9"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.10/ordewell-0.17.10-linux-x64.tar.gz"
      sha256 "0f46e09e129cd7092d3d54469ca1c8ca9b84bc7e1025fd53fca42c983477e3c3"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
