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
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.10/ordewell-0.18.10-darwin-arm64.tar.gz"
      sha256 "63486cbb09d2fb752d968944fb06d933c952e748f24924bc98df4ae798e9861b"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.10/ordewell-0.18.10-darwin-x64.tar.gz"
      sha256 "116577468f4c37e4646af2652ff44152d7996e2963c0b3d17319bf682f66cd18"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.10/ordewell-0.18.10-linux-arm64.tar.gz"
      sha256 "838a41a0ec78e5a316aa48f3e90fdd1bd6c9c8a8f0023d96f6d6284d602863dd"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.10/ordewell-0.18.10-linux-x64.tar.gz"
      sha256 "d33781b32ec3276f8045f9ba795af6ae1652d760328006c965122ac6d58f8e04"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
