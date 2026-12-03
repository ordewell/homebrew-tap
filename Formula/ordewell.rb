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
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.2/ordewell-0.15.2-darwin-arm64.tar.gz"
      sha256 "20c45599fcbe23342a8d61ecd76e7d79de7de11ef1c70d52363d2c76547b18eb"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.2/ordewell-0.15.2-darwin-x64.tar.gz"
      sha256 "7221a006d2ce0e736f544208e1023d7a4feb68eee1eae59c8ee41419a858e1c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.2/ordewell-0.15.2-linux-arm64.tar.gz"
      sha256 "11b11f33a0acb952ae266aef4e92842a60f0876c16c8acd39126fda2280586b7"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.2/ordewell-0.15.2-linux-x64.tar.gz"
      sha256 "585c01ddea89bb32c663778b9fda931469d553dd79e08477567e602ad074f68d"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
