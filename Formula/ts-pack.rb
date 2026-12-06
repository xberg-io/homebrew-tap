# typed: false
# frozen_string_literal: true

class TsPack < Formula
  desc "Tree-sitter language pack CLI - download and manage 426 parser grammars"
  homepage "https://github.com/xberg-io/tree-sitter-language-pack"
  version "2.0.0"
  license any_of: ["MIT", "Apache-2.0"]

  bottle do
    root_url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v2.0.0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "6eeb60adf561efc64b8f51b7ed7b42912c0c1ccf6113f02c6218a2dfef1faac6"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "75225cf8ebf5c4963a48814773dfd7ea8c4bfa8cef522acf61685a1d9b8acd4d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5b9aac0eca4f1e3253a6432c001462d3d687d2dabe5df43a5682c3c6535a075b"
  end

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-aarch64-apple-darwin.tar.gz"
    sha256 "63b9b7e4f62dd95fe56dc085d79f201b757f0b0e057ad794952aea22da2f2b77"
  end

  on_linux do
    on_arm do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9e4019ef0d1f56c0bf425cd39c0eeb6f387929f704fd79cfbb81683e78d8ec4b"
    end

    on_intel do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/ts-pack-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf3e415742fa38fff8a28984126b3b26c761df629e3acd896edbc57dd5e0dfcf"
    end
  end

  def install
    bin.install "ts-pack"
  end

  test do
    assert_match "ts-pack", shell_output("#{bin}/ts-pack --help")
  end
end
