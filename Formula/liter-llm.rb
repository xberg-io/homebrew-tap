# typed: false
# frozen_string_literal: true

class LiterLlm < Formula
  desc "Universal LLM API client with native bindings for 14 languages"
  homepage "https://xberg.io"
  url "https://github.com/xberg-io/liter-llm/archive/v3.2.1.tar.gz"
  sha256 "aa09d0e48d2ca4742666e308742f6aeccd8ce2e110da552475a06b551f859d3a"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/liter-llm/releases/download/v3.2.0"
    sha256 cellar: :any, arm64_linux: "ff015d0297fdbb504da6cb8e98d1afe6146f4e66af85b79f5ba94073cf2a3322"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "4e02b3af7fdad308273c9117ce5b0a74d2e9572792d21b02e75a96d2d50fc805"
    sha256 cellar: :any, x86_64_linux: "a4653451720b78658911fa1d3e3d1627b2ea92517b3fe6919c72979f9f2e2777"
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
