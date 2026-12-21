# typed: false
# frozen_string_literal: true

class LiterLlm < Formula
  desc "Universal LLM API client with native bindings for 14 languages"
  homepage "https://xberg.io"
  url "https://github.com/xberg-io/liter-llm/archive/v3.0.7.tar.gz"
  sha256 "6f664640d397f88055bc20e7362494d321ff83f95ad591e0f58af3c48b254bcc"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/liter-llm/releases/download/v3.0.6"
    sha256 cellar: :any, arm64_linux: "79f7440a53284ec6204d55cb3a8125a2451ac87c0258cbe8b9e3e71bb80f0b2d"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "52936ceda7726f758df417682f6352a2eb51adfab94ff5c70b498e6317b1d94f"
    sha256 cellar: :any, x86_64_linux: "65069e1b2e522e485aa55abc3a8977187ac81cfe8de44091a616ebcc2eaf1adf"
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
