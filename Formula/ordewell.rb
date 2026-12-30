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
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.1/ordewell-0.20.1-darwin-arm64.tar.gz"
      sha256 "5ee4897dab599f4deb71c71588bab1a2f5e9cf94628375590622493c84a29291"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.1/ordewell-0.20.1-darwin-x64.tar.gz"
      sha256 "99234e8240943bad4ce5d0b7edba8f3718b0946ede5d293dacfcc02ed2a20577"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.1/ordewell-0.20.1-linux-arm64.tar.gz"
      sha256 "801b49492fcd33d102b9becf46e76583fe9ad6ce872e725ece20660884924ef6"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.20.1/ordewell-0.20.1-linux-x64.tar.gz"
      sha256 "015ef7307289025af916657fc412b251a34918b34ed52b2abc15e25e7913943e"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
