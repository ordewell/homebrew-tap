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
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.1/ordewell-0.17.1-darwin-arm64.tar.gz"
      sha256 "b357be1f26c2b523fc723513263166fe3104fcd5c1ba0c503782e2e14adc7e3d"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.1/ordewell-0.17.1-darwin-x64.tar.gz"
      sha256 "1424dac5490ead37bde1e44cbc59f1238bafbc5918d55989c8bae57d8bf587e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.1/ordewell-0.17.1-linux-arm64.tar.gz"
      sha256 "847b0cb25303a3d629a2ecba46314c4c3de7158785583d4a49b5bc2c798368db"
    end
    on_intel do
      url "https://github.com/ordewell/ordewell/releases/download/v0.17.1/ordewell-0.17.1-linux-x64.tar.gz"
      sha256 "d42c211c24486dee4f8cdf5136aa261a09255fd67d3c6bbd448a195c3fe130af"
    end
  end

  def install
    bin.install "ordewell"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ordewell --version")
  end
end
