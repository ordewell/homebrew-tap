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
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.2/ordewell-0.18.2-darwin-arm64.tar.gz"
      sha256 "ca14d553da39caff75480545ba09116e0ba0887bd94d52ac22a02348102bbd52"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.2/ordewell-0.18.2-darwin-x64.tar.gz"
      sha256 "19b76bfc4284e5e46cdc25f2336b1e5084ca061a3779b423811b39928ebfc94e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.2/ordewell-0.18.2-linux-arm64.tar.gz"
      sha256 "3ec89124542b91c3cbb59ae3cacb4e3fb424d2b75d9bdae6ceab6bf5ad46ac08"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.2/ordewell-0.18.2-linux-x64.tar.gz"
      sha256 "4d238983479237aa13cf5bdd6c189bb709125ffcbebd9855f702b33eddd21fb7"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
