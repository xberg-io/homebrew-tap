# typed: false
# frozen_string_literal: true

class LiterLlm < Formula
  desc "Universal LLM API client with native bindings for 14 languages"
  homepage "https://xberg.io"
  url "https://github.com/xberg-io/liter-llm/archive/v3.0.3.tar.gz"
  sha256 "530b932365ad8d151884d829b61cea18affbcfb2b1e98c55e5b7e5686ff9fc36"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/liter-llm/releases/download/v3.0.2"
    sha256 cellar: :any, arm64_linux: "f75e25245f4562daaecb66df7c022922489bafb883d16dc8cae66e008996a244"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "c73badca7b1da2227c405d8332de23b6ab333e59b6aeb4b44734d39d69701b4b"
    sha256 cellar: :any, x86_64_linux: "347bc8e3ca41df9c335608d9fb7b3e5b273b166706dd973d4c109924449a6e18"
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
