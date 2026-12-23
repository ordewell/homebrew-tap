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
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.1/ordewell-0.18.1-darwin-arm64.tar.gz"
      sha256 "eac9a2d9d39566f32efb51fef43a8f0e16ee0850f73bef33f93dc36424b4ebfe"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.1/ordewell-0.18.1-darwin-x64.tar.gz"
      sha256 "8c249b6fb11f89af01c362075b762db60b9497c07b546efed9dceea665666525"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.1/ordewell-0.18.1-linux-arm64.tar.gz"
      sha256 "b766ad91edcfaf88e9f19cc52595d28cbbce07df5746beb1cb555a850734633a"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.1/ordewell-0.18.1-linux-x64.tar.gz"
      sha256 "28c9d3e1450a6cbbae16f9f24f8777b4b3c6b0e8942aefe5dd6d9961cca89702"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
