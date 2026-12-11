# typed: false
# frozen_string_literal: true

class LiterLlm < Formula
  desc "Universal LLM API client with native bindings for 14 languages"
  homepage "https://xberg.io"
  url "https://github.com/xberg-io/liter-llm/archive/v3.0.4.tar.gz"
  sha256 "949d356a24fd98a2a3ac5c9b93ea2451e4f5a6fc192433d9fcba9013f1891a7a"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/liter-llm/releases/download/v3.0.3"
    sha256 cellar: :any, arm64_linux: "d3543ddc68f5a243dd4b06331e35bcf33268e47cde74c3b31b847fb57a92c688"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "d01601eba763803db77de74bf34658dd1ed6115edd271681b3f847c566766b06"
    sha256 cellar: :any, x86_64_linux: "687e39c107faaa90a34aaae297fac45e826baf26b6532a4aff6109892b08ddcf"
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
