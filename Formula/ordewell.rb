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
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.8/ordewell-0.15.8-darwin-arm64.tar.gz"
      sha256 "307206e3cf6fef374053944a6572304cf38f2f4645786b7d58f986aeb371ffa1"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.8/ordewell-0.15.8-darwin-x64.tar.gz"
      sha256 "96be9ae8ba7aee6212e332cb3cd0ac009f124dd6f48cafff2d73f2e2db2d9349"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.8/ordewell-0.15.8-linux-arm64.tar.gz"
      sha256 "a21143663f4515d2da3aa479f653bf5e13e7a3614e83d1ec789463b9b3671bf4"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.15.8/ordewell-0.15.8-linux-x64.tar.gz"
      sha256 "e1f01ac567d4d09c9708aa0089d5cb6b4f75cd2ddf6aa747ee8fda3cb8cb5025"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
