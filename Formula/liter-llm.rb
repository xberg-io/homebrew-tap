# typed: false
# frozen_string_literal: true

class LiterLlm < Formula
  desc "Universal LLM API client with native bindings for 14 languages"
  homepage "https://xberg.io"
  url "https://github.com/xberg-io/liter-llm/archive/v2.8.0.tar.gz"
  sha256 "c4184a6cfd6beeea4bd29e871548c4b658f7e9c3157dd20605db947746bd65f3"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/liter-llm/releases/download/v2.8.0"
    sha256 cellar: :any, arm64_linux: "2c734548057121035bc957b8c5d373ed593c47ee4f2d647d0476677395054f29"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "533385ba419fcbff7f7ddb0cdfcf30a8c53c4132bb1287a3f6f9be686401c62d"
    sha256 cellar: :any, x86_64_linux: "6a57a312e0b0a4753dae8b4c878c7cac5e963c300fb18c91150b35abb0887787"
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
