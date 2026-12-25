# typed: false
# frozen_string_literal: true

class LibhtmlToMarkdown < Formula
  desc "C library for HTML to Markdown conversion (FFI bindings)"
  homepage "https://github.com/xberg-io/html-to-markdown"
  version "4.2.0"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/html-to-markdown/releases/download/v4.2.0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "007487f3673683a59de85133f965dc03b0ae05396c8ec0674f970e1799500d85"
    sha256 cellar: :any, arm64_sequoia: "02acec3127df989b2558c5caec2c093c4f5e35176878ff7da9730778ccb6f6b1"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a0aab3997f53b46a401cc7f4845e126b38097d4fa8d3c99cfa288458f6449adf"
  end

  # macOS is Apple Silicon only. The url stays at on_macos scope, not in an on_arm block, so
  # Homebrew's every-os/arch validation always finds a url; depends_on refuses Intel installs.
  on_macos do
    url "https://github.com/xberg-io/html-to-markdown/releases/download/v#{version}/html-to-markdown-rs-ffi-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "c02a7f2e049005378b5d274a870f0b6ec6ed5184509cff2bd507cd000f2552d0"
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/xberg-io/html-to-markdown/releases/download/v#{version}/html-to-markdown-rs-ffi-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c9887a766f7cb682d00ecd27d261d762e77e3fa5f9ef7ba6fed96c1b3775d011"
    end

    on_intel do
      url "https://github.com/xberg-io/html-to-markdown/releases/download/v#{version}/html-to-markdown-rs-ffi-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "875b6406722e383844d3083f91af298f4cc6fb770f4c949f9f830b0327fb896f"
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
