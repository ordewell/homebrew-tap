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
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.5/ordewell-0.17.5-darwin-arm64.tar.gz"
      sha256 "cb94ca050b1f7985ec84dbe74e7075b1df4e261cc37b7696ae5df1c1e3249c01"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.5/ordewell-0.17.5-darwin-x64.tar.gz"
      sha256 "7903b2d187d3446241eb4d6e06b655bfdca2a7b00c7214173d99a01b92e9625c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.5/ordewell-0.17.5-linux-arm64.tar.gz"
      sha256 "cb2087b324c89f030084107d0720ac51586b06dd56a53be4602a89f263353dcf"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.5/ordewell-0.17.5-linux-x64.tar.gz"
      sha256 "c6c6da923649b73f79d2218ee3bc450de6e90ecb8a00a7bee7e99118e13c0cba"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
