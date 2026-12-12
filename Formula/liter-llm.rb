# typed: false
# frozen_string_literal: true

class LiterLlm < Formula
  desc "Universal LLM API client with native bindings for 14 languages"
  homepage "https://xberg.io"
  url "https://github.com/xberg-io/liter-llm/archive/v3.0.5.tar.gz"
  sha256 "588cce626432e84ff0c9a063aa583245cdfe820e0a431e60d60ab5f0d4368a45"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/liter-llm/releases/download/v3.0.5"
    sha256 cellar: :any, arm64_linux: "5db2da59ffab29494334d9081c3a665ad72858b36434a2877ed88867b7d036cd"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "9604352dcd35d552be50984637181f254eabe473feb25865bf70a76e1818910b"
    sha256 cellar: :any, x86_64_linux: "ffa7b394c8c895d7514b70cd85b3d2f28214ad9c1c2118eff0ddcb2072f87ea1"
  end

  head "https://github.com/xberg-io/liter-llm.git", branch: "main"

  depends_on "rust" => :build
  depends_on 'protobuf' => :build
  depends_on 'openssl@3' => :build

  def install
    # ~keep Bottles are tagged for macOS 15, the org floor; Homebrew would otherwise target the build host.
    ENV["MACOSX_DEPLOYMENT_TARGET"] = "15.0" if OS.mac?
    system("cargo", "install", *std_cargo_args(path: "crates/liter-llm-cli"))
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/liter-llm --version")
  end
end
