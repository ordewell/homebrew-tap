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
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.11/ordewell-0.17.11-darwin-arm64.tar.gz"
      sha256 "37191d356f92969bc523a85bf277b634b5b7eb49a352c52975d3725e4eae8810"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.11/ordewell-0.17.11-darwin-x64.tar.gz"
      sha256 "ee776c8894aae62a438864da5102844d2e2d443f21345a89d74d2a1d8087c3c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.11/ordewell-0.17.11-linux-arm64.tar.gz"
      sha256 "33f43d56b8ee6eb63ce7982f95e3bd4e92fe57cde70a9aa0b19df4a25522240b"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.11/ordewell-0.17.11-linux-x64.tar.gz"
      sha256 "da1c3cc705323a496f75948b7415d281f3bba26d49dab1868e9a8c0abee5ebbe"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
