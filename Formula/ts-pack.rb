# typed: false
# frozen_string_literal: true

class TsPack < Formula
  desc "Tree-sitter language pack CLI - download and manage 461 parser grammars"
  homepage "https://github.com/xberg-io/tree-sitter-language-pack"
  version "2.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v2.3.0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "f962b7390c46ededf95ca9cfa6f4b0ca1cca107318f654086906f616a5500211"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "d7cd8044b3d874e5e92b66cf577fede1089f056d435b6338d53d928f7f8a8b12"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "984540d605859a63d708c5bfadeb608022a36bf7297529d0e776e5051fb84402"
  end

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-aarch64-apple-darwin.tar.gz"
    sha256 "6d272defd0df9f208c3762169e0bc310e8394f5e3bea3292f20ac654809974a2"
  end

  on_linux do
    on_arm do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e620289f5676f89df1cda4f306201e787bb3ffd3a7323c864c5c34601197132"
    end

    on_intel do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8eda949f63072db1389ae977876de8434d6e8b41d363aab57ed15b139628e8cb"
    end
  end

  def install
    bin.install "ts-pack"
  end

  test do
    assert_match "ts-pack", shell_output("#{bin}/ts-pack --help")
  end
end
