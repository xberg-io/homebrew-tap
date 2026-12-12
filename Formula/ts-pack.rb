# typed: false
# frozen_string_literal: true

class TsPack < Formula
  desc "Tree-sitter language pack CLI - download and manage 426 parser grammars"
  homepage "https://github.com/xberg-io/tree-sitter-language-pack"
  version "2.2.0"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v2.2.0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "de493a704cbaf7d882570529d97ac959d68619e22ca86de9313e63cfcb9c26a5"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "ada037da44c70d840231cfcb8b3cbd1dde8cf0e325e86b50c57730711bb5e6ee"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ac00b1bb80159e8a860bc687beabed46fec187291d4e1d236168ca5cfbeebd8e"
  end

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-aarch64-apple-darwin.tar.gz"
    sha256 "f26692f9279333f62c167baf4406cd06a676621ceb6be7a0f0c39412f38b470d"
  end

  on_linux do
    on_arm do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "241c57a25bc25c61af2b2b6c502ac8759444d6fcbb257892dd29ee30f8d93460"
    end

    on_intel do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a6376557cbf8edfde4333c800f3876ad879d6bfc30172190ced8cfe8efcd48dc"
    end
  end

  def install
    bin.install "ts-pack"
  end

  test do
    assert_match "ts-pack", shell_output("#{bin}/ts-pack --help")
  end
end
