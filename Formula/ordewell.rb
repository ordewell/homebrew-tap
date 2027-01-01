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
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.4/ordewell-0.20.4-darwin-arm64.tar.gz"
      sha256 "8ff5f16314156bf963e5f827a979f460ae270139d9d68bfc2cfab75a0631a7ca"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.4/ordewell-0.20.4-darwin-x64.tar.gz"
      sha256 "cedfd487f6396ed6a56939fb340b1f71be29b04fb0519ab2b5074930377b5633"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.4/ordewell-0.20.4-linux-arm64.tar.gz"
      sha256 "b2ff7bb6f803d5e535e2ee7ca111ee23cf4fec4dc27ed85b45e77628cf12940d"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.4/ordewell-0.20.4-linux-x64.tar.gz"
      sha256 "00e755ed09d677e860ef45c01f445c7c965923184abdcc67c16be604c39c1264"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
