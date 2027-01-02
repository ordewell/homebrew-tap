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
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.6/ordewell-0.20.6-darwin-arm64.tar.gz"
      sha256 "b515d2bd74aceb4ed5c68cf564d9be2000173c5f318fe0f49509d2de5a415c31"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.6/ordewell-0.20.6-darwin-x64.tar.gz"
      sha256 "fa1b39e3269e3ac52ef5482bf8f4c460ea440af72ad73266c04a56fbcc32a11d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.6/ordewell-0.20.6-linux-arm64.tar.gz"
      sha256 "d6d760c0865c03a723dd6fc98f7d1d30f7ae71c92fe9b436fb38624cad511658"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.6/ordewell-0.20.6-linux-x64.tar.gz"
      sha256 "17c5b7ab2c3875b793e36e68454883981908bcef2dd46436048c59e3b9489ea8"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
