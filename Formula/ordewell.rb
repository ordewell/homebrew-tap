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
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.0/ordewell-0.16.0-darwin-arm64.tar.gz"
      sha256 "2a94820a86b446a994e7944ab276180d82ec6b2ef4ec9a188d52cc34d16804a5"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.0/ordewell-0.16.0-darwin-x64.tar.gz"
      sha256 "ae91b79a5209e935b690c0aa5cf37607d1da7a075a71f9065f9b5e43f3553ee4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.0/ordewell-0.16.0-linux-arm64.tar.gz"
      sha256 "31a73c786c2231f9ba131f60f5755e929bbb5c36dd40f35f1942d96e26fa4cdd"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.0/ordewell-0.16.0-linux-x64.tar.gz"
      sha256 "c511bc009979defb2e2f7450fac0e2f3b39562d21fd5874a771d3b90c68dfbba"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
