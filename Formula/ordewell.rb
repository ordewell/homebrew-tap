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
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.7/ordewell-0.15.7-darwin-arm64.tar.gz"
      sha256 "e41331bfb7c6db9603db7b690d33e0f8739e4aca01ede4282b976fbde0165315"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.7/ordewell-0.15.7-darwin-x64.tar.gz"
      sha256 "ffd67229ce1d6027b1993b7ff311c2d5edf93dd268cc71a9089f30e4e9149c9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.7/ordewell-0.15.7-linux-arm64.tar.gz"
      sha256 "c31ec05bbdc22fd04381dfab01547b116ff342e772f2643123bec0d517f8c554"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.7/ordewell-0.15.7-linux-x64.tar.gz"
      sha256 "075fdf80e9172c32533f3642077efc02fb34ccb45fde45104aa4adf50ba2af0a"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
