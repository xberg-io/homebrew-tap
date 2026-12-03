# typed: false
# frozen_string_literal: true

class TsPack < Formula
  desc "Tree-sitter language pack CLI - download and manage 371 parser grammars"
  homepage "https://github.com/xberg-io/tree-sitter-language-pack"
  version "1.28.1"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v1.28.1"
    sha256 cellar: :any_skip_relocation, arm64_linux: "8ff3da36f241f34db48d1a9f9e8bd83229434e5638ea08525eab717aa4d88512"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "ce2679047512061f562348b5664cd1792d97e71182b2cce98fadfef71a1da2c9"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b798c7ffcb63e10856b3a03fba3c44d90d4b4284a8ada396afaec757a6360c08"
  end

  on_macos do
    on_arm do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-aarch64-apple-darwin.tar.gz"
      sha256 "8b99d5e9c190027e62bc8aaa0ca75cbdd9b1dbd1a52d4f14aae7800846ebe629"
    end

    on_intel do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-x86_64-apple-darwin.tar.gz"
      sha256 "1f0dd852524be24a4232d04e8a96fe06c3f4bfadf05e7e7be2fcd3ad829d122a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "39a15af7c72b6ca7e4650ea06a20bd2717dc39fce533ad8e3e15337d96507794"
    end

    on_intel do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6d2cf7aa4032e45914794e47eefddabd1f1a29d75238bec794b91038e101a99"
    end
  end

  def install
    bin.install "ts-pack"
  end

  test do
    assert_match "ts-pack", shell_output("#{bin}/ts-pack --help")
  end
end
