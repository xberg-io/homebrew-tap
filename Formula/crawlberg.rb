# typed: false
# frozen_string_literal: true

class Crawlberg < Formula
  desc "High-performance web crawling engine CLI"
  homepage "https://github.com/xberg-io/crawlberg"
  url 'https://github.com/xberg-io/crawlberg/archive/v2.1.0.tar.gz'
  sha256 'd0052a9a831235699cba20acd2f456dc31bdfe5017e020f7657b3a9044e05ba8'
  license "Elastic-2.0"

  bottle do
    root_url "https://github.com/xberg-io/crawlberg/releases/download/v2.1.0"
    sha256 cellar: :any, arm64_linux: "167dd9f21e77ae6448158c0a17052d01a918f90757d780695ec1520731dd3d40"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "469bacd4f1065c132ce197be44e3d9a46026473a2359f05898b2e36750935795"
    sha256 cellar: :any, x86_64_linux: "df805f6fa195dbe641ec8abbeb3850285e494cf7a570b3e99a8b4d8434862736"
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
