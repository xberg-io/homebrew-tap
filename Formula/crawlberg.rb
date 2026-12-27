# typed: false
# frozen_string_literal: true

class Crawlberg < Formula
  desc "High-performance web crawling engine CLI"
  homepage "https://github.com/xberg-io/crawlberg"
  url 'https://github.com/xberg-io/crawlberg/archive/v2.2.0.tar.gz'
  sha256 '92dbb03b30675f9e310e0c6906fb6e92d0a7c585799651943a45108c967000f5'
  license "Elastic-2.0"

  bottle do
    root_url "https://github.com/xberg-io/crawlberg/releases/download/v2.2.0"
    sha256 cellar: :any, arm64_linux: "621657ca9887904a562f9b12753b4219f7f01927993b43626b287a135df61a2c"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "954a00e73672931866d5306024fb0c98a7095c49eb10e48a71dd8b05ea330872"
    sha256 cellar: :any, x86_64_linux: "bf62a3ee8d53d51ec611516eb5707be1d6148020fc7949b41741a9059f524c9f"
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
