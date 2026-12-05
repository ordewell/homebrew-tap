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
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.6/ordewell-0.15.6-darwin-arm64.tar.gz"
      sha256 "dd6015d6bf7d78306a8049bfef570d65feb5342fc16fdf1584afa639c15fd3fc"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.6/ordewell-0.15.6-darwin-x64.tar.gz"
      sha256 "22be6f10652229841e0adf0c7b60a48e6d7c6f64e578f7e7eb293952c9e73936"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.6/ordewell-0.15.6-linux-arm64.tar.gz"
      sha256 "de196bf14c835f709a108b5b020bcf3e2424cecbce24e1dbf0af3150ee38cd22"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.6/ordewell-0.15.6-linux-x64.tar.gz"
      sha256 "42728e3088e48db4e2803d168eb15e4ad838373ef3291eca33ccb1a27f035d08"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
