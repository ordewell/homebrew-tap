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
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.4/ordewell-0.17.4-darwin-arm64.tar.gz"
      sha256 "5bc41a316b5c20d0a83d390d662ec8960d7da2d2935a1b4e9fa045c9a11dc5f9"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.4/ordewell-0.17.4-darwin-x64.tar.gz"
      sha256 "cf56b6a132ef8f7e44bb02c5468e52061be8989e80b36aaae89db84277b776c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.4/ordewell-0.17.4-linux-arm64.tar.gz"
      sha256 "336a0c3ea829e746db0d7a0b68e754f27bc33b668bc97df00a19cdacc2795977"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.4/ordewell-0.17.4-linux-x64.tar.gz"
      sha256 "2f16cd389ec4e6b6b9bfd5c455b659ad538c0d548327c52002cec51b7d21150e"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
