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
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.4/ordewell-0.18.4-darwin-arm64.tar.gz"
      sha256 "d879b12a69da87781d66b5115c8c398510ed87e0c1f0d79d2d9ec73e96fd6dc3"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.4/ordewell-0.18.4-darwin-x64.tar.gz"
      sha256 "730cd341c20bf04851d89ed67082fb649f4860a19b803eefbdbba2133f226d27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.4/ordewell-0.18.4-linux-arm64.tar.gz"
      sha256 "46288f84796c019b8b0bb88dffd9987ab6d5fa0419d44b9c1465a72195a0e603"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.4/ordewell-0.18.4-linux-x64.tar.gz"
      sha256 "87e3a55c27c10d7e3fef2c8159ab170eb2c537a84f9056a856910294ea0acd59"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
