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
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.5/ordewell-0.15.5-darwin-arm64.tar.gz"
      sha256 "6e1107bc72bf06923610d1578cedf96b83e2bc10f96307544edefc03cca4993e"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.5/ordewell-0.15.5-darwin-x64.tar.gz"
      sha256 "a6f10e5367eb4e082cc552b55a222611555bcbb93c55cd3a97071491d669d5d1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.5/ordewell-0.15.5-linux-arm64.tar.gz"
      sha256 "e1a4f1da60703667f9696067902e604692df7ce3242b3435d15a99e48645256a"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.5/ordewell-0.15.5-linux-x64.tar.gz"
      sha256 "457dc80f9cac5f2159a7b0935fa1b5c1109ab7074c65348d2e72c6d52733ed20"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
