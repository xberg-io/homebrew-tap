# typed: false
# frozen_string_literal: true

class TsPack < Formula
  desc "Tree-sitter language pack CLI - download and manage 587 parser grammars"
  homepage "https://github.com/xberg-io/tree-sitter-language-pack"
  version "2.4.0"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v2.4.0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "13a989e326bb27ffc22a35da93b18fe0d97496df84af3b866f7aafee0b48e755"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e0202bd67823fb3a9be35b1c149e5456987b3d80c4915007a1aca45de4f6cf69"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "98c5b9f4c0c6cad0a83be4e6d272b7c4281c05eb0e2138ad0b3f1f7d6378c953"
  end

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
