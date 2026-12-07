# typed: false
# frozen_string_literal: true

class LiterLlm < Formula
  desc "Universal LLM API client with native bindings for 14 languages"
  homepage "https://xberg.io"
  url "https://github.com/xberg-io/liter-llm/archive/v2.9.0.tar.gz"
  sha256 "2cec79fe50e5ba39ddd156f2ef0a8886b8fc5d3975192c3092aaf35251c90f10"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/liter-llm/releases/download/v2.8.1"
    sha256 cellar: :any, arm64_linux: "92dfc282a2e8b839b1da0aaec1e17eac13a631eef29d10b421b28adff20cfed9"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "4295d4020e0f830ee439c34c93a16a82ab6d6b266ea822a0938efb479e6fbc4f"
    sha256 cellar: :any, x86_64_linux: "97b3510fe68c3a0a551ace79e0743c99d8bbe4410f6612b4ac615f783d396dd2"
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
