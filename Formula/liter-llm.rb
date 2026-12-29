# typed: false
# frozen_string_literal: true

class LiterLlm < Formula
  desc "Universal LLM API client with native bindings for 14 languages"
  homepage "https://xberg.io"
  url "https://github.com/xberg-io/liter-llm/archive/v3.3.1.tar.gz"
  sha256 "a17bc365519f00f5298f9b9d39efb591a18c599044f7ed994bb9be6a5e8f5333"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/liter-llm/releases/download/v3.3.0"
    sha256 cellar: :any, arm64_linux: "41011a3e3ef2cb12a8280a764c7764eeeacf36fa22d1e8b7cb3e396259abfddd"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "c757b0182fe00eb99dd2b9787a6d3272e8d0426cdeafba56d98527d9061749ad"
    sha256 cellar: :any, x86_64_linux: "1d4243a1cb1728d20bf6a135d59394d33ad4adb2b23af731a195c08acb51d70e"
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
