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
      url "https://github.com/ordewell/ordewell/releases/download/v0.19.0/ordewell-0.19.0-darwin-arm64.tar.gz"
      sha256 "8edef40fe8de58e7882d8268684d064b54ac6355df0bc4b38996509de757e818"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.19.0/ordewell-0.19.0-darwin-x64.tar.gz"
      sha256 "b9c2b599967835ab50e43db1985ffc9b95cb0c6ae6cc4af9ca7b760d9d3094a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.19.0/ordewell-0.19.0-linux-arm64.tar.gz"
      sha256 "188f4c44cac84c61ad20c73c9c991221b6df506216e3bcb516a43062f5147598"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.19.0/ordewell-0.19.0-linux-x64.tar.gz"
      sha256 "4fde287f29f65739ee58f3e91663f8809a2b23f83399067cdae48763d4b820fc"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
