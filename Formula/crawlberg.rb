# typed: false
# frozen_string_literal: true

class Crawlberg < Formula
  desc "High-performance web crawling engine CLI"
  homepage "https://github.com/xberg-io/crawlberg"
  url 'https://github.com/xberg-io/crawlberg/archive/v2.0.1.tar.gz'
  sha256 'ad3d701c6b217b0a55041d25ebfd45f67c9c7e32d3c39f522f6aec9a33c55d6d'
  license "Elastic-2.0"

  bottle do
    root_url "https://github.com/xberg-io/crawlberg/releases/download/v2.0.1"
    sha256 cellar: :any, arm64_linux: "9a9bcd0ee11cee1cc7ec116ebe32b46c59c0f2cdb1f593b2d51618a6585b2e69"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "738122402a3fbea387f8e4b81d5eef5cc559e8fe9957683a16b4ef580622acac"
    sha256 cellar: :any, x86_64_linux: "141a9d87d179330f648371daf6bce78cb8bc3003aa2bc061fbc7cf5e09fba412"
  end

  head "https://github.com/xberg-io/crawlberg.git", branch: "main"

  depends_on "cmake" => :build
  depends_on "pkg-config" => :build
  depends_on "rust" => :build

  def install
    # ~keep Bottles are tagged for macOS 15, the org floor; Homebrew would otherwise target the build host.
    ENV["MACOSX_DEPLOYMENT_TARGET"] = "15.0" if OS.mac?
    ENV["OPENSSL_DIR"] = Formula["openssl"].opt_prefix
    system("cargo", "install", "--features", "api,mcp,mcp-http", *std_cargo_args(path: "crates/crawlberg-cli"))
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/crawlberg --version")
  end
end
