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
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.4/ordewell-0.16.4-darwin-arm64.tar.gz"
      sha256 "d9f8c32362727e992b40ec06c3940602236b001c0160223c9c85c03ee26097b1"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.4/ordewell-0.16.4-darwin-x64.tar.gz"
      sha256 "88c8aaa9b45a755259f13a5cb9d11b73c9940f9127dc54abc26964ca2274457f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.4/ordewell-0.16.4-linux-arm64.tar.gz"
      sha256 "8a01a8b06f92c520ad60d62f924c89999e8a639e2d39494743bf6f085fcf1111"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.4/ordewell-0.16.4-linux-x64.tar.gz"
      sha256 "5b7393698a738ce65b393148e24ad8eff3a47ae720b1e7a66aade592212cf1a3"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
