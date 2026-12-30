# typed: false
# frozen_string_literal: true

class LiterLlm < Formula
  desc "Universal LLM API client with native bindings for 14 languages"
  homepage "https://xberg.io"
  url "https://github.com/xberg-io/liter-llm/archive/v3.3.1.tar.gz"
  sha256 "a17bc365519f00f5298f9b9d39efb591a18c599044f7ed994bb9be6a5e8f5333"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/liter-llm/releases/download/v3.3.1"
    sha256 cellar: :any, arm64_linux: "b476de35f3b1090defd28245522b80288f3414b55e88876c20c166fbbc591668"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "e3b2d82a997fafb952b81dc8fcaa4a47b64814056285ed99da30fa7a78a73f18"
    sha256 cellar: :any, x86_64_linux: "96d76000f5fe9cfeab28b25b397cb1e6cf51183dd12e515ba0679f0b2395a3b2"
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
