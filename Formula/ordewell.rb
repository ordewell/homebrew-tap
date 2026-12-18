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
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.8/ordewell-0.17.8-darwin-arm64.tar.gz"
      sha256 "38796c136d84403d9c9b9c584aab8bfdb20777b6eb8157bda3bb3371f3bcd589"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.8/ordewell-0.17.8-darwin-x64.tar.gz"
      sha256 "cbfba0c66ffe51d570f8a58608a3903fdc5b194c97b3dd91e20d79d79d4d3ea5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.8/ordewell-0.17.8-linux-arm64.tar.gz"
      sha256 "9778220a948fec2b506742b594a121fdda4bb47daee97506a8e8594e4cd2dbdd"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.8/ordewell-0.17.8-linux-x64.tar.gz"
      sha256 "276a3e4c8ca4f01dd756a1d8665b02dcc74b8f067c58d17532a1ed0dbf1b188a"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
