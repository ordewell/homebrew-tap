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
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.0/ordewell-0.15.0-darwin-arm64.tar.gz"
      sha256 "f373b6515965873ae1fd10421452b5db304d1153b72f13d7d126d7cd271a2fa1"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.0/ordewell-0.15.0-darwin-x64.tar.gz"
      sha256 "d8513283c7f10eb7ee6e95f246cfc551a1af0db767ac26c5d916a72d860c352a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.0/ordewell-0.15.0-linux-arm64.tar.gz"
      sha256 "a3eff715595915cb5c16de076b840067bfac2fbffbc2ccffb083a97c79c06a93"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.0/ordewell-0.15.0-linux-x64.tar.gz"
      sha256 "a8725a75aa03f6c6fd72ad9853ee436547e76f92b48087898ed987f3a09b3ba2"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
