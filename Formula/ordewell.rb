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
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.9/ordewell-0.18.9-darwin-arm64.tar.gz"
      sha256 "20dfe1f56dc13bed0dc1550d2eb263b06c09a78de89ebbfd4360e01a7cfbba36"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.9/ordewell-0.18.9-darwin-x64.tar.gz"
      sha256 "6058a700af9086a091f1e46b14530cb69f49088fc2d6ab2ee8dfc22fac91ed6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.9/ordewell-0.18.9-linux-arm64.tar.gz"
      sha256 "c7f2e30e32715a35aab1d52957d24cce8b5b7d179e268ee3b9dc5f90ae48e05a"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.18.9/ordewell-0.18.9-linux-x64.tar.gz"
      sha256 "0fb989b3d2ce511b9a218cfda823c313f215a707ab7d2593063220a19b2dc218"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
