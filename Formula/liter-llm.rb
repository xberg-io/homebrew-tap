# typed: false
# frozen_string_literal: true

class LiterLlm < Formula
  desc "Universal LLM API client with native bindings for 14 languages"
  homepage "https://xberg.io"
  url "https://github.com/xberg-io/liter-llm/archive/v3.1.0.tar.gz"
  sha256 "cb34a9a17a1c62d246d21eb2c5e869031ae9d78ffecccd15ae874968f822404e"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/liter-llm/releases/download/v3.1.0"
    sha256 cellar: :any, arm64_linux: "10e3c175b4f043a6a280fb01b100f2e40ecc83770af707a3bb070da3dc1d0dc3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "4c52d81d956501cfde60de4cf414fc83e5d9a59dbd5b231703bfc6ba646a00f3"
    sha256 cellar: :any, x86_64_linux: "55932ac0008b637bf63de77cba855424d7e2be3b98a177bc12458358bcbd3b5e"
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
