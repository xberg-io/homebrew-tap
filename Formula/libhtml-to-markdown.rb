# typed: false
# frozen_string_literal: true

class LibhtmlToMarkdown < Formula
  desc "C library for HTML to Markdown conversion (FFI bindings)"
  homepage "https://github.com/xberg-io/html-to-markdown"
  version "4.1.1"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/html-to-markdown/releases/download/v4.1.1"
    sha256 cellar: :any_skip_relocation, arm64_linux: "3dfbdc1915527486f04b9fceb5e3721469045cce6603336114bfe1053fb18e8c"
    sha256 cellar: :any, arm64_sequoia: "13e32a4274bd1002aa5440480c176aea9c383d3c5b5fa127b9afef1b13755528"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "bf1cde7ccb11ce1aaa3e21efc56659fb81cc6682c01b1d3059d12f3e67394a56"
  end

  # macOS is Apple Silicon only. The url stays at on_macos scope, not in an on_arm block, so
  # Homebrew's every-os/arch validation always finds a url; depends_on refuses Intel installs.
  on_macos do
    url "https://github.com/xberg-io/html-to-markdown/releases/download/v#{version}/html-to-markdown-rs-ffi-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "767669188154c71cbac89e283118ce58c068f46108245d4879ff8bf558e3af15"
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/xberg-io/html-to-markdown/releases/download/v#{version}/html-to-markdown-rs-ffi-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed5249738a10eb862474a3dcd7ccdee9a3f4b313a6dc3ce40d5a72cd78f77fe0"
    end

    on_intel do
      url "https://github.com/xberg-io/html-to-markdown/releases/download/v#{version}/html-to-markdown-rs-ffi-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7ab0d3e54eae27f81614be1643e9aaef7ab378debc84d28f566348f197027e4e"
    end
  end

  def install
    include.install "include/html_to_markdown.h"

    if OS.mac?
      lib.install Dir["lib/*.dylib"]
    elsif OS.linux?
      lib.install Dir["lib/*.so"]
    end
    lib.install Dir["lib/*.a"]

    (lib / "pkgconfig").install "share/pkgconfig/html-to-markdown-rs.pc"

    inreplace lib / "pkgconfig/html-to-markdown-rs.pc", /prefix=.*/, "prefix=#{prefix}"

    (lib / "cmake/html-to-markdown-rs").install Dir["lib/cmake/html-to-markdown-rs/*"]
  end

  test do
    (testpath / "test.c").write <<~C
      #include <html_to_markdown.h>
      #include <stdio.h>
      int main(void) {
          const char *v = html_to_markdown_version();
          printf("html-to-markdown %s\\n", v);
          return v ? 0 : 1;
      }
    C

    system ENV.cc, "test.c", "-o", "test",
           "-I#{include}", "-L#{lib}", "-lhtml_to_markdown_ffi"
    assert_match version.to_s, shell_output("./test")
  end
end
