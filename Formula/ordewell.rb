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
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.3/ordewell-0.16.3-darwin-arm64.tar.gz"
      sha256 "69bd1d5fa7e01964bc8470eda9632559675e72edfcd9348a123e26ea392fd755"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.3/ordewell-0.16.3-darwin-x64.tar.gz"
      sha256 "4fbd528310e62fe4e2f297da9af87a6c42d6ffbc6620f9921632db9c0c8e85bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.3/ordewell-0.16.3-linux-arm64.tar.gz"
      sha256 "1255acbf7ed002efcb96e8c5300302247cd0341075f28ff3ce0b6a7bd2d6a633"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.3/ordewell-0.16.3-linux-x64.tar.gz"
      sha256 "3bd7433378384ef66de8044409bbad98df7bfafd0a064be711cb4a42f6cfc9fd"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
