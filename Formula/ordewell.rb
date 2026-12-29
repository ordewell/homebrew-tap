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
      url "https://github.com/ordewell/ordewell/releases/download/v0.19.3/ordewell-0.19.3-darwin-arm64.tar.gz"
      sha256 "4815daba82754c0659dde3d2a459d58a793c400642084c1ebf61479d148fb1f8"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.19.3/ordewell-0.19.3-darwin-x64.tar.gz"
      sha256 "c0761abe7adcf552beaac0b641efcc8ec768dd2997edb6730ac3495922fea99c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.19.3/ordewell-0.19.3-linux-arm64.tar.gz"
      sha256 "6907ab12fad2583ffd101c7aa9590195772cd5f3021555791257ead7af54a731"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.19.3/ordewell-0.19.3-linux-x64.tar.gz"
      sha256 "6df7ff55d9b05d9867387df6de4d04f2291d3a0b9c4eb7f1444982b07f043f5b"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
