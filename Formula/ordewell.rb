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
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.2/ordewell-0.16.2-darwin-arm64.tar.gz"
      sha256 "267db0915a6de7aaf900b298ccd4e9a291f151f3805b271343aff39331504e0d"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.2/ordewell-0.16.2-darwin-x64.tar.gz"
      sha256 "d69343c4d07e257623906613d0ca9076e671591432525faf6e4ff005fd619089"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.2/ordewell-0.16.2-linux-arm64.tar.gz"
      sha256 "fcc1bc859ff14f92df9bf7d257ebce219f006311daba537ecf545245b5d17a98"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.2/ordewell-0.16.2-linux-x64.tar.gz"
      sha256 "56d24d17a08f0cdbc8c0348edceb7aeae58c42eba06ef4a3f8c107227cede57f"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
