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
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.1/ordewell-0.15.1-darwin-arm64.tar.gz"
      sha256 "de497a436baad19b0f776bf5928425d33df42b02b1f2ff494dbb5f32f7b1f688"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.1/ordewell-0.15.1-darwin-x64.tar.gz"
      sha256 "059bfaee7d0847e3ab01e68ccf8f1132f847cc2f226a7b1d578f9cb259f00167"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.1/ordewell-0.15.1-linux-arm64.tar.gz"
      sha256 "4a183e59772d4574d75c3e92695cd7ababfb0705f25363e1787f52fb85914cfd"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.1/ordewell-0.15.1-linux-x64.tar.gz"
      sha256 "2dc11929d9db04c6fd2991a94733d525531713eea6b7eab5b5dc3153c64b932a"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
