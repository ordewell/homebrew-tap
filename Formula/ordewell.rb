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
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.7/ordewell-0.18.7-darwin-arm64.tar.gz"
      sha256 "fa8b863e00114bed6b8726471e4ed027e8dddc156de6863a3f9ff13c168a55fa"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.7/ordewell-0.18.7-darwin-x64.tar.gz"
      sha256 "093cace0cdcaa87338c11be88b2367bbb1e6d245955506c5fe6e7a4acdf440ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.7/ordewell-0.18.7-linux-arm64.tar.gz"
      sha256 "95a10b0ee53da446c774a8732f725ef41438f93fe5ccc86dfb3ced79c440f9a2"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.7/ordewell-0.18.7-linux-x64.tar.gz"
      sha256 "9017a5116a7e1b0d3cf90167e2a22e2283fd8e3bd39a9dd98dd1d1b70748339d"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
