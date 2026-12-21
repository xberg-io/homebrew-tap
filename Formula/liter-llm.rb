# typed: false
# frozen_string_literal: true

class LiterLlm < Formula
  desc "Universal LLM API client with native bindings for 14 languages"
  homepage "https://xberg.io"
  url "https://github.com/xberg-io/liter-llm/archive/v3.0.7.tar.gz"
  sha256 "6f664640d397f88055bc20e7362494d321ff83f95ad591e0f58af3c48b254bcc"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/liter-llm/releases/download/v3.0.7"
    sha256 cellar: :any, arm64_linux: "40b5b7adee2660285cb555e749ffd6410b7895a8a51b9716596a29103c47a6af"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "a07293b0b00a3c364c3cdcdee9a1756abf6cf1b0e2fc3ff90412d482184c68ce"
    sha256 cellar: :any, x86_64_linux: "8a7228d8e7950277a5d17f61300278ce77bb07427dc4464433407e26e29893b7"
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
