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
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.1/ordewell-0.16.1-darwin-arm64.tar.gz"
      sha256 "27824c41e00919ff42dd1b77f4e105ca8939dae1e68ab75ce790d0f6a163b4e2"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.1/ordewell-0.16.1-darwin-x64.tar.gz"
      sha256 "be45bb563ece90884bc40902e860f949ca1c53bac1204439bc13564feb3be5bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.1/ordewell-0.16.1-linux-arm64.tar.gz"
      sha256 "c284ffb6c8d89fd5f210f66528e685f77cd82f8b24d561d12c34640da27fd36d"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.16.1/ordewell-0.16.1-linux-x64.tar.gz"
      sha256 "f59c5187279ce8e100fda5c8ef1d669a7ecef170270ad8db6dfb1c476392b1db"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
