# typed: false
# frozen_string_literal: true

class Crawlberg < Formula
  desc "High-performance web crawling engine CLI"
  homepage "https://github.com/xberg-io/crawlberg"
  url 'https://github.com/xberg-io/crawlberg/archive/v1.13.7.tar.gz'
  sha256 'ed3c18f4631b0e619497aabc84f48c9eef895cdd92e38dec5aa4cd1bc7e1146b'
  license "Elastic-2.0"

  bottle do
    root_url "https://github.com/xberg-io/crawlberg/releases/download/v1.13.7"
    sha256 cellar: :any, arm64_linux: "8489ba8f10ae2ba7d84ee2decfd44c035fcc59cf642a49403231501e34cf7aeb"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "3940eb21cb7ab7a7878de411e4506858fe5dcd089a5ab64d1bd7f20e22c6993c"
    sha256 cellar: :any, x86_64_linux: "b43f131ad69b3ddc4905c53d99b4a4c1e6cff160a2790912264bf1b9bad93db3"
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
