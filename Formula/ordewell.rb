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
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.4/ordewell-0.15.4-darwin-arm64.tar.gz"
      sha256 "59d6ac5f0bff6a37557acbf6b4e0f6f794090c7f0aad2ffc0677958f46194201"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.4/ordewell-0.15.4-darwin-x64.tar.gz"
      sha256 "c9b7a8947bf311cd70f322f9c128ec6273c08913f4c7a0332b04626040247b9d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.4/ordewell-0.15.4-linux-arm64.tar.gz"
      sha256 "2d67dd4df82d17b10f0980284050c2cec3d4e64b4b1fb965be0e60d1e2cb620b"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.4/ordewell-0.15.4-linux-x64.tar.gz"
      sha256 "684efd12f2190ff67deebeb420510aae9535596abe096c30489dc00240dcfecc"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
