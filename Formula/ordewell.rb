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
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.6/ordewell-0.18.6-darwin-arm64.tar.gz"
      sha256 "5bc51cc959e34c51292552f9d111b975fc26708c958810b76028cdf4e6e220f9"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.6/ordewell-0.18.6-darwin-x64.tar.gz"
      sha256 "19fe2345fd106918a1e9b3af2e031ea34420395d6c0dec79c9cc20a080a07b31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.6/ordewell-0.18.6-linux-arm64.tar.gz"
      sha256 "ad8ec784c3c55e8afcb7ba662e313d6ec8b53474706b7c8a2de78e0c6093145c"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.6/ordewell-0.18.6-linux-x64.tar.gz"
      sha256 "d7fb9b3fd521f9f437670c8c7c8f877ff2d2cba0d7cbc38c8621ffcba1865642"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
