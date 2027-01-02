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
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.5/ordewell-0.20.5-darwin-arm64.tar.gz"
      sha256 "3a03fa6e702ae9ddbb4e4ca1a77c0ed59abf11d74ecc59c3cfdac710ba9e8140"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.5/ordewell-0.20.5-darwin-x64.tar.gz"
      sha256 "d92200f1a19ac629a6b04a9fec3c695efba58ca1f791593a96b8d0aa7a51df12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.5/ordewell-0.20.5-linux-arm64.tar.gz"
      sha256 "c8719c30f941fed16906bb5ee2910478cc19a8f9500ec41a15e8387237fac677"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.5/ordewell-0.20.5-linux-x64.tar.gz"
      sha256 "ebcfb487895edcb56596ea43d78e51ca44be55d5683ff2ff22ce60f79a67fb44"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
