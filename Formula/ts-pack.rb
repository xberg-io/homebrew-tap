# typed: false
# frozen_string_literal: true

class TsPack < Formula
  desc "Tree-sitter language pack CLI - download and manage 371 parser grammars"
  homepage "https://github.com/xberg-io/tree-sitter-language-pack"
  version "1.29.0"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v1.29.0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "2a73e66eafeb7119609126d74f18396e2a0299e3f16be897be479ece8d13946d"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "6cbeb7148c81323d7063c4685974362171f4e038b9b2331ec62756d0824552c4"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6e628daf61d26e153be2581d8e4d7db8a4463f194a82df682a5fb3646749d6ad"
  end

  on_macos do
    on_arm do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-aarch64-apple-darwin.tar.gz"
      sha256 "e082306bc1eb4f95a9c2194800b24b3248fa0ee1155be979e8a233e41f601900"
    end

    on_intel do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-x86_64-apple-darwin.tar.gz"
      sha256 "3711724b3d39df265c6fe47165d8f694f0050c99d886f20ad9e1c4302cd099c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d63e3555e8857f534d6aafc8760bc25b6284b5089eb0c86ffde5cfa5124848bb"
    end

    on_intel do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ff0b93352a1c4f67083b54db04bb894cda9780542a9da20dd4c69f6186d59e9"
    end
  end

  def install
    bin.install "ts-pack"
  end

  test do
    assert_match "ts-pack", shell_output("#{bin}/ts-pack --help")
  end
end
