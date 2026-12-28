# typed: false
# frozen_string_literal: true

class LiterLlm < Formula
  desc "Universal LLM API client with native bindings for 14 languages"
  homepage "https://xberg.io"
  url "https://github.com/xberg-io/liter-llm/archive/v3.3.0.tar.gz"
  sha256 "0f3730de2635e3f432cb0c6121109b6c3757d89c940726c76130bb803891be24"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/liter-llm/releases/download/v3.2.1"
    sha256 cellar: :any, arm64_linux: "e91e4753d024f409a518d25b31bb96d7c8dd8193613441e1e6c53ecf08938234"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "29d9b1af20be61427227d409073b97fcb9c13b3f2805381c8938c61d47d14aa7"
    sha256 cellar: :any, x86_64_linux: "4579175be4a310216a35ca7a7838e3ab7e09d4aff8a50a80693efbfabfb7d3ed"
  end

  head "https://github.com/xberg-io/liter-llm.git", branch: "main"

  depends_on "rust" => :build
  depends_on "protobuf" => :build
  depends_on "openssl@3" => :build

  def install
    # ~keep Bottles are tagged for macOS 15, the org floor; Homebrew would otherwise target the build host.
    ENV["MACOSX_DEPLOYMENT_TARGET"] = "15.0" if OS.mac?
    system("cargo", "install", *std_cargo_args(path: "crates/liter-llm-cli"))
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/liter-llm --version")
  end
end
