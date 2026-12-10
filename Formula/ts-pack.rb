# typed: false
# frozen_string_literal: true

class TsPack < Formula
  desc "Tree-sitter language pack CLI - download and manage 426 parser grammars"
  homepage "https://github.com/xberg-io/tree-sitter-language-pack"
  version "2.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v2.1.1"
    sha256 cellar: :any_skip_relocation, arm64_linux: "352acb1b10179a8327ab997d3e31248de71160f4e83cfebad2d15443fc6c13f2"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "6945e235cb8919da660d5f5d7f84815f01814193568ef8722ae51e553a75559d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ec104d294b08593883d799faf449fc15b4a2705d7cc2b10e7f091a058a34aff0"
  end

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-aarch64-apple-darwin.tar.gz"
    sha256 "09a8559e5be03ed18d1cde4cdd486481dd495a8071c487c6a76fab0bee0f6662"
  end

  on_linux do
    on_arm do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e553caa3024ebde60b86ea8552d28e8fe6765402c992c3a94cf3229b44e6ac95"
    end

    on_intel do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0c385eb73a8caf3eff05b4eb530feca64e50cf1ea57485470645f984c7843d58"
    end
  end

  def install
    bin.install "ts-pack"
  end

  test do
    assert_match "ts-pack", shell_output("#{bin}/ts-pack --help")
  end
end
