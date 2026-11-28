# typed: false
# frozen_string_literal: true

class LiterLlm < Formula
  desc "Universal LLM API client with native bindings for 14 languages"
  homepage "https://xberg.io"
  url "https://github.com/xberg-io/liter-llm/archive/v2.7.8.tar.gz"
  sha256 "308ae11ba97a8a1a01b6ef7d89aa4548f3a821b5a9241756b2fc0ec4088c2532"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/liter-llm/releases/download/v2.7.8"
    sha256 cellar: :any, arm64_linux: "467386f5ee6bd3eb51bf4283eddef00c3758af65331929de46ef0604cd6a6379"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "cc25bc5573bbb81d494bc87978df24e87c91d49cf0f9aabc6fdd214c7b1af45d"
    sha256 cellar: :any, x86_64_linux: "5f804d56913dc9f5d7a00b99de141b2743f4e118a3f74a2f1b6e6ee6488a9f73"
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
