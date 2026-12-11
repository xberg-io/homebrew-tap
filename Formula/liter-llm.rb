# typed: false
# frozen_string_literal: true

class LiterLlm < Formula
  desc "Universal LLM API client with native bindings for 14 languages"
  homepage "https://xberg.io"
  url "https://github.com/xberg-io/liter-llm/archive/v3.0.4.tar.gz"
  sha256 "949d356a24fd98a2a3ac5c9b93ea2451e4f5a6fc192433d9fcba9013f1891a7a"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/liter-llm/releases/download/v3.0.4"
    sha256 cellar: :any, arm64_linux: "35ee99be27971fa0afced19b0e293ac3e0568e51df626967fb62ad28b3823e08"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "ac07cef9b31735dd57c95109745507dbf9a92dfd182cc0c06af530a761f8ffef"
    sha256 cellar: :any, x86_64_linux: "d6cacc1f0905cb76b6113932e31077e0459e88411abd90c66ce397ab22780efb"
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
