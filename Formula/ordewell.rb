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
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.0/ordewell-0.20.0-darwin-arm64.tar.gz"
      sha256 "1143b6e6a63073d9cc7e4dd6b797b174234e053dc97031b4007edff313c84196"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.0/ordewell-0.20.0-darwin-x64.tar.gz"
      sha256 "0c82024ce97861ab5a75a38ff1a0c6a3389cdb736730474c7760c342d5f06f96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.0/ordewell-0.20.0-linux-arm64.tar.gz"
      sha256 "542b56f5d6ada530aebe7fb03b66e7f37f76c1391865388e6514be4f1b06deed"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.0/ordewell-0.20.0-linux-x64.tar.gz"
      sha256 "7fa5ec0671da6d7f031e68ddfc48f0120a175161e4f14f425aa9780e03afe27a"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
