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
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.11/ordewell-0.15.11-darwin-arm64.tar.gz"
      sha256 "8621b34b76605bbd11ad11c7d2c3ebc1312f84065c70d19e0016ff0a3afb3892"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.11/ordewell-0.15.11-darwin-x64.tar.gz"
      sha256 "acf6601476175f12ae40b41592490ce085428375d0c0b94c2085f6d994ae31e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.11/ordewell-0.15.11-linux-arm64.tar.gz"
      sha256 "612402f8bf4bb1cbf477668a1c689d0dbec1f746e5b7d9720df7e5a6fdea5759"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.11/ordewell-0.15.11-linux-x64.tar.gz"
      sha256 "930865ecdaafe788439b7d43ffa755f43d8745b7e3d9f00243cc7476dba47326"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
