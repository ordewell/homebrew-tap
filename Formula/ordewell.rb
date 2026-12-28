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
      url "https://github.com/ordewell/ordewell/releases/download/v0.19.2/ordewell-0.19.2-darwin-arm64.tar.gz"
      sha256 "cdc8a51886918adb4ecef37b74ce6c86a02b09803ba7ce4c206a2afeea135015"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.19.2/ordewell-0.19.2-darwin-x64.tar.gz"
      sha256 "e8dd0e063e49f02003bbef8b67716db4d71c260ee6b7ce840096f4aa36b6a9a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.19.2/ordewell-0.19.2-linux-arm64.tar.gz"
      sha256 "3223346226e1419ebd42b0c51070ecdbcabcbf945e86c9523af2aaa85c942e49"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.19.2/ordewell-0.19.2-linux-x64.tar.gz"
      sha256 "9b5d986398350cd7b30ba5144ae37ede91db8b05c54c0ff41234f0d3d7613eaa"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
