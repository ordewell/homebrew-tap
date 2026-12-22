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
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.0/ordewell-0.18.0-darwin-arm64.tar.gz"
      sha256 "b211561b06790c023c1d41306ed4c71cbc074492eac4bc9eb3b6eeac398c57f6"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.0/ordewell-0.18.0-darwin-x64.tar.gz"
      sha256 "7c471891f35234ded72182b98860053916fac3811336450b7c29188054dbc03a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.0/ordewell-0.18.0-linux-arm64.tar.gz"
      sha256 "196bbac077e91112178fdd032365c30e481bc98d8bf74548f2109cd1bb548f56"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.0/ordewell-0.18.0-linux-x64.tar.gz"
      sha256 "ad9f4ecfcdc0bb40921ea7b17ddc940b5ab4a9dde4fff07fe372455cafb66080"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
