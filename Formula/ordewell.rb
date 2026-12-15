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
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.2/ordewell-0.17.2-darwin-arm64.tar.gz"
      sha256 "c9b4090e1c13ad6e81d2fbb34f736487fa7249af192e8dcf09c59539bed65fe2"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.2/ordewell-0.17.2-darwin-x64.tar.gz"
      sha256 "146475854bedf52c5c8cc84ab97348fdb5d4ce16ab4562948c32b859903d641a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.2/ordewell-0.17.2-linux-arm64.tar.gz"
      sha256 "dca2f74f3a496866fb34a33903c2e7fc650eab445192822221b885764297629c"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.2/ordewell-0.17.2-linux-x64.tar.gz"
      sha256 "51411010569e7cedad306ca5287aa64dcb5fc9396bcd02da34cd318f6e581aef"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
