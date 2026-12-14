# typed: false
# frozen_string_literal: true

class Crawlberg < Formula
  desc "High-performance web crawling engine CLI"
  homepage "https://github.com/xberg-io/crawlberg"
  url 'https://github.com/xberg-io/crawlberg/archive/v2.1.1.tar.gz'
  sha256 'f6195de8dbf199b1fb6550ec53b2e1f76ca40e2adda35edd2eccd255c8bae06a'
  license "Elastic-2.0"

  bottle do
    root_url "https://github.com/xberg-io/crawlberg/releases/download/v2.1.1"
    sha256 cellar: :any, arm64_linux: "1e327e5035c85063881c3fc5d2f608061a8d1902fd39711c47f6e67828066c46"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "753a92781e1857ca45f3f89ce875288008dfb2614546ecc973f9da626036f51e"
    sha256 cellar: :any, x86_64_linux: "e1315ab6b2d458152cea3d172fa27a683ae974fa27de5035d77c5fb65658e10c"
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
