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
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.0/ordewell-0.17.0-darwin-arm64.tar.gz"
      sha256 "393c15677d9d3e4cef4c29983dc36c4d952881382f9eddf21337c822be088627"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.0/ordewell-0.17.0-darwin-x64.tar.gz"
      sha256 "7f8ee2606a99eeb1c448821dd7c516b57798365cdbea672be50979e63b9bb521"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.0/ordewell-0.17.0-linux-arm64.tar.gz"
      sha256 "9762137aa99ed2204a42e0a77d3f7ec648f08c55e76f11ab42717a809e839d4f"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.0/ordewell-0.17.0-linux-x64.tar.gz"
      sha256 "7aa134f1bf5e14c958982d26bce897111a67515e18c780d502af1e0a6f7285c4"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
