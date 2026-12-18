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
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.7/ordewell-0.17.7-darwin-arm64.tar.gz"
      sha256 "a9f2ba9043a24c184b462ba646d59381ce434112c55093a626db156dd5879fc4"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.7/ordewell-0.17.7-darwin-x64.tar.gz"
      sha256 "a05528498b01d441460161ca9555609c8c298dae845415c395846da47762cc60"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.7/ordewell-0.17.7-linux-arm64.tar.gz"
      sha256 "b84d8e3ae020bcf8955d773e4b4d9d4e8e4094422c7c0a5eefdf27143c8e6c9f"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.7/ordewell-0.17.7-linux-x64.tar.gz"
      sha256 "2951cd260f24dab913e74a1cff20e597b86a271c147293f4de52fc35801053b6"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
