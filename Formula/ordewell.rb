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
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.6/ordewell-0.17.6-darwin-arm64.tar.gz"
      sha256 "6dd1e1f0d87a5d06dccc2fd7818b6d24e2309cf62a1144a147a76d190f3c5873"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.6/ordewell-0.17.6-darwin-x64.tar.gz"
      sha256 "130da873e4bbdf95a96d09601e4f461bd1826ee5b392fe613bf17aa71bee938e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.6/ordewell-0.17.6-linux-arm64.tar.gz"
      sha256 "fe53845862508a09163253cfeac329189922c21590504bbb1b7bf43da5d6f030"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.6/ordewell-0.17.6-linux-x64.tar.gz"
      sha256 "6942e7ab789743275b98757b4dc96613913acab02c25b96300efa9234dc8d6b3"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
