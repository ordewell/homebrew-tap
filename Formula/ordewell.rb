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
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.2/ordewell-0.20.2-darwin-arm64.tar.gz"
      sha256 "25fbe03fced747e9005817dfdb9a73f40cb6d63323dcbaaf1d6b36681a799af6"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.2/ordewell-0.20.2-darwin-x64.tar.gz"
      sha256 "c2b6e9b47a0d26ec78f02f27968136ad33459f0fb325e17ed5754a0d6dab9c78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.2/ordewell-0.20.2-linux-arm64.tar.gz"
      sha256 "ac0fc5907fa5d5871f2c89e2f3a2c89c7d2b4148f1466b2b8c1a11f4de27d87d"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.2/ordewell-0.20.2-linux-x64.tar.gz"
      sha256 "dc10a1827104b37a3f07c031f2523226d5c42a9ee50ca16e7e05c2826c03587b"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
