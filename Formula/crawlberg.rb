# typed: false
# frozen_string_literal: true

class Crawlberg < Formula
  desc "High-performance web crawling engine CLI"
  homepage "https://github.com/xberg-io/crawlberg"
  url 'https://github.com/xberg-io/crawlberg/archive/v2.0.0.tar.gz'
  sha256 '79a848980ca059c2198dad959322326126af6b9653d4996e93449aa00133c249'
  license "Elastic-2.0"

  bottle do
    root_url "https://github.com/xberg-io/crawlberg/releases/download/v2.0.0"
    sha256 cellar: :any, arm64_linux: "b796253e0ac16d4815b25d88fb5ca27946543ca8ca70a5734478778de0ccbd0e"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "94c729a41166831e375ddc6b7034f6f459963faaee4110c049485510dfc4d7cf"
    sha256 cellar: :any, x86_64_linux: "b7e83a3501cb2e9bab8a8f1cf17aa7891fba739d0c764051e51ad2c4f6606b66"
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
