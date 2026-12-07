# typed: false
# frozen_string_literal: true

class LiterLlm < Formula
  desc "Universal LLM API client with native bindings for 14 languages"
  homepage "https://xberg.io"
  url "https://github.com/xberg-io/liter-llm/archive/v2.9.0.tar.gz"
  sha256 "2cec79fe50e5ba39ddd156f2ef0a8886b8fc5d3975192c3092aaf35251c90f10"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/liter-llm/releases/download/v2.9.0"
    sha256 cellar: :any, arm64_linux: "91c00dec4d2713714e1897cf34729763aeb4b398d32df42a5e22132c99c3d8e8"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "c7e4008d0b7175f89d0b326b2257942f868caeb1e4077a87fe4e3ecdc1ecce22"
    sha256 cellar: :any, x86_64_linux: "f435093eca189f222f277c23f122326d4c742c84e084d80139f1e9b8db2bfcb3"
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
