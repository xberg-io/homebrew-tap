# typed: false
# frozen_string_literal: true

class TsPack < Formula
  desc "Tree-sitter language pack CLI - download and manage 426 parser grammars"
  homepage "https://github.com/xberg-io/tree-sitter-language-pack"
  version "2.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v2.1.0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "a1a84ff4570e740813bf15943b9f574e398759fd1c7ef1464a0b31e2ba074905"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "8ea266a3685b0a4c09b4a16bc9261680e87649bf243a3a354bf77529581e9274"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c6353e3cb2f07fd4f29850a283379cc4a28e8ebf22fc62e1b1d6cbdf7306bec5"
  end

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-aarch64-apple-darwin.tar.gz"
    sha256 "4bff21a815ad52a3dbe5ba6779b69e5f50051b8529564b3c18a17f2b4a92b1c8"
  end

  on_linux do
    on_arm do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1baef3cef1c984d17aed3de928b7b581fcc555a21283f14d319f0a59a19ec257"
    end

    on_intel do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e3fe7082875d40cf16ad3b3085293e0ca2b742720bc147731ce12681043d177d"
    end
  end

  def install
    bin.install "ts-pack"
  end

  test do
    assert_match "ts-pack", shell_output("#{bin}/ts-pack --help")
  end
end
