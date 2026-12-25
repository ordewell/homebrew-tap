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
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.8/ordewell-0.18.8-darwin-arm64.tar.gz"
      sha256 "c76f8021b341207b4db8fb0d182ad882df4bac9e4b0326daa8b9575966aca2be"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.8/ordewell-0.18.8-darwin-x64.tar.gz"
      sha256 "cdbbf3514ae5c13c369dbfeddd69473507b9e1b2fd9786302465622bea71da5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.8/ordewell-0.18.8-linux-arm64.tar.gz"
      sha256 "1e97361c3e95e528fc8cecb654a817259956fad7037e801180c371d2e4ac2295"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.8/ordewell-0.18.8-linux-x64.tar.gz"
      sha256 "12f630be3f379ad63b07458f531558520c49b95aed4d7e63b4a5ed8b5b01f835"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
