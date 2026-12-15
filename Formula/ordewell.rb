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
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.3/ordewell-0.17.3-darwin-arm64.tar.gz"
      sha256 "ab291f3fa7513202f4bd3b3ecf9cdcf762856097cd179ef3c2ee5d3d3a09fcfc"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.3/ordewell-0.17.3-darwin-x64.tar.gz"
      sha256 "a2874c770dfc28c3a3c4024babfe8d2302d17010a4b21543e3f12f05224e47f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.3/ordewell-0.17.3-linux-arm64.tar.gz"
      sha256 "e83df4d212c2c14beb7ed1af01edc03d18660ad1944b5b5be2e04dd07e73dbc5"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.3/ordewell-0.17.3-linux-x64.tar.gz"
      sha256 "fdce9e370063db051b953d9edd97bbb61171f3ff3ca357ef6e00ab3f6ec5cbb6"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
