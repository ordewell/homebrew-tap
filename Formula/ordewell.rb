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
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.5/ordewell-0.18.5-darwin-arm64.tar.gz"
      sha256 "2f5d5021e91d0c8280a3ccb19ab5444d546fd57e86a47e8777a6698e4c13621a"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.5/ordewell-0.18.5-darwin-x64.tar.gz"
      sha256 "28f56b6bef885fbba57ed4d146afcc653bbc83bd01879c05b569fa5ae4cd8bd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.5/ordewell-0.18.5-linux-arm64.tar.gz"
      sha256 "1ec75f1ec349cd12aaad3b4110673a6ef4d256e17dd2ee9cb70474ff082caaef"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.5/ordewell-0.18.5-linux-x64.tar.gz"
      sha256 "6653068029c17378bfba3d8cef9c655a287767c94436e5e89d14ff3cef37066b"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
