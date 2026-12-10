# typed: false
# frozen_string_literal: true

class LiterLlm < Formula
  desc "Universal LLM API client with native bindings for 14 languages"
  homepage "https://xberg.io"
  url "https://github.com/xberg-io/liter-llm/archive/v3.0.2.tar.gz"
  sha256 "413a77c5659583110feb6afdb86b41550f0edaf7a6833bc9a9a7c028cc5cacf0"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/liter-llm/releases/download/v3.0.0"
    sha256 cellar: :any, arm64_linux: "eb4e6951147d760fbaf0510ac33d4931b2b8e5dc5126c8206ffc437c58d0f349"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "b1b24a5da1cf57e91170e65a6b2d2beadcf957c474d96418321456da6cff9a49"
    sha256 cellar: :any, x86_64_linux: "60bcbeb3c2f99e9ddac7960cef4ae06403e0052ec9d7158856b8fc699789810f"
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
