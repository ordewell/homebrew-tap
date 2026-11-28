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
      url "https://github.com/ordewell/ordewell/releases/download/v0.14.18/ordewell-0.14.18-darwin-arm64.tar.gz"
      sha256 "882a09603d1126c52b02c37340e312a875fcb1bf7d245061877c696ee1efe5d2"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.14.18/ordewell-0.14.18-darwin-x64.tar.gz"
      sha256 "da2d968060edbbe957c0c4619623fc3ac972de92f1cf20eb89d74669431a7b13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.14.18/ordewell-0.14.18-linux-arm64.tar.gz"
      sha256 "8618acd5a1cd778d998d320a6b776547f2e48d339917a38ba8bec6d43f93e3d0"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.14.18/ordewell-0.14.18-linux-x64.tar.gz"
      sha256 "1204a8b42b0ef1f82b4f75322eec62d78d53803d5e6979ce8a550b3fd3d803e9"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
