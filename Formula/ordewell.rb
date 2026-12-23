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
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.3/ordewell-0.18.3-darwin-arm64.tar.gz"
      sha256 "e392a3f4ceb0efda4b214a361ef2e31eae4a52ec1d0292db2ffe91f80ec7f93a"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.3/ordewell-0.18.3-darwin-x64.tar.gz"
      sha256 "31a9bbd57f4d7f6a55e9a37f44924755b651a1489166c88de948d0d3f4673f78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.3/ordewell-0.18.3-linux-arm64.tar.gz"
      sha256 "4cc3cca132a083aae221796fc4b44bb82e1c63f67c6bbed576b911d00cef8678"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.3/ordewell-0.18.3-linux-x64.tar.gz"
      sha256 "dea0344341eecfdcc3c9aec915c80385f7086a30bb5fd8759d5b8560bb7da5b3"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
