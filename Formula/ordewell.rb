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
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.9/ordewell-0.17.9-darwin-arm64.tar.gz"
      sha256 "a092b01445472a3b5062b1283e9c38e211bbba965f5924e5a536c8469897f90e"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.9/ordewell-0.17.9-darwin-x64.tar.gz"
      sha256 "8ca4d3b33289ce1106013eb54cbee45678536924f41a13cc6e256463eea99092"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.9/ordewell-0.17.9-linux-arm64.tar.gz"
      sha256 "f8c5f55143ce99434cf76d33bdb3a4dfe41c4dfeb2b24b1c8c8ce9939c04a5db"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.9/ordewell-0.17.9-linux-x64.tar.gz"
      sha256 "3cc4a0fd2f93d175ce5d626be40fdb32d243b4832b07bc73baede93fdf38a3f4"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
