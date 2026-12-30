# typed: false
# frozen_string_literal: true

class TsPack < Formula
  desc "Tree-sitter language pack CLI - download and manage 587 parser grammars"
  homepage "https://github.com/xberg-io/tree-sitter-language-pack"
  version "2.4.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-aarch64-apple-darwin.tar.gz"
    sha256 "aa2b3bccfe50edad2b449f1f6118e0a409843615b2d3a30b7c7f58ca9c44ff82"
  end

  on_linux do
    on_arm do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a21cfcf4bc6d16b0161d2356c69791e7b34af8e491352e8dac568e79860eee2"
    end

    on_intel do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "be1c04ba36500d3e7e0ac83bfab5860408c1b4f270c36517c48576d5d97e83f1"
    end
  end

  def install
    bin.install "ts-pack"
  end

  test do
    assert_match "ts-pack", shell_output("#{bin}/ts-pack --help")
  end
end
