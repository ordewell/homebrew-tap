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
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.3/ordewell-0.15.3-darwin-arm64.tar.gz"
      sha256 "e4b802288debd055e8b6ab120bf17083a5dd64c5e7719f0bc8aaeadc26532d84"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.3/ordewell-0.15.3-darwin-x64.tar.gz"
      sha256 "f28e9abc1affe7a7cd51b9e2b5e9dbadfd9c4f06f1374cbd69fb23492ead82f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.3/ordewell-0.15.3-linux-arm64.tar.gz"
      sha256 "09d1aab8d04433d1f9fa993a1805c8bec557b145a9679601508fc48ebdebe38a"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.3/ordewell-0.15.3-linux-x64.tar.gz"
      sha256 "08d932e6ec49869b39a620bded373ad8555fb22dd18015e22d02fa006dc1db5a"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
