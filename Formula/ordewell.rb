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
      url "https://github.com/ordewell/ordewell/releases/download/v0.19.1/ordewell-0.19.1-darwin-arm64.tar.gz"
      sha256 "d0a34bc1d7916f240f13ca921941d7d33636196d7786e8e4880e1ac298f4a739"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.19.1/ordewell-0.19.1-darwin-x64.tar.gz"
      sha256 "18379c1c8e0ec9f4acb2816b3b6373b298b2aac76db583194255f7eaf49bbe40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.19.1/ordewell-0.19.1-linux-arm64.tar.gz"
      sha256 "ac7d4fa742a6b2db343a057278c5407cb3016e6001c147fd4dfa6f13e2c58296"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.19.1/ordewell-0.19.1-linux-x64.tar.gz"
      sha256 "61fd8bea615c2d0f46f993e2f0e236c70fff3befb9abe6216c28bb611db2cec5"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
