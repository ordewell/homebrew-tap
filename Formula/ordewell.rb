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
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.9/ordewell-0.15.9-darwin-arm64.tar.gz"
      sha256 "fd388ed9b7e45ab00b5632edfe272ac865d7de62c44b44b746d9de8c7deab1ae"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.9/ordewell-0.15.9-darwin-x64.tar.gz"
      sha256 "534fec79603cdce9b7fbeb8db338c3b19dce1210f5ffb925ff43090022be0ce2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.9/ordewell-0.15.9-linux-arm64.tar.gz"
      sha256 "18a38201bec307b9ac66872e6517a12c0ee965086f94e9e3906dde1ab594288a"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.9/ordewell-0.15.9-linux-x64.tar.gz"
      sha256 "52e13bcc2a742df05d84724ce3769f6106fa1e9e8163e0047e86581502bd4cd7"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
