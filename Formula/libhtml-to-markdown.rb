# typed: false
# frozen_string_literal: true

class LibhtmlToMarkdown < Formula
  desc "C library for HTML to Markdown conversion (FFI bindings)"
  homepage "https://github.com/xberg-io/html-to-markdown"
  version "4.3.0"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/html-to-markdown/releases/download/v4.3.0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "c0ffb08dcd90d92a4e2b16dd5f765f05baac451ac4667d325464e41ecf6f7571"
    sha256 cellar: :any, arm64_sequoia: "f977d31ae6a932e17ce21364be4b416f430d97ef9f8587bcb679bcfe04490f19"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "edf92f6482e8fe3d0bcca92c40198bbb8ce2bb88040d6e7d41de7b9c710caaa6"
  end

  # macOS is Apple Silicon only. The url stays at on_macos scope, not in an on_arm block, so
  # Homebrew's every-os/arch validation always finds a url; depends_on refuses Intel installs.
  on_macos do
    url "https://github.com/xberg-io/html-to-markdown/releases/download/v#{version}/html-to-markdown-rs-ffi-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "b88b61e20c39b1a629a400cf36332bad28f899e78710a1230e5ca2cef61d9c61"
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/xberg-io/html-to-markdown/releases/download/v#{version}/html-to-markdown-rs-ffi-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bab906c8013fa11a455eeb067db66706fd261ce4948e6955d9a150c9a23d6f9e"
    end

    on_intel do
      url "https://github.com/xberg-io/html-to-markdown/releases/download/v#{version}/html-to-markdown-rs-ffi-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b0f983b3bf193fdee87405707f4d9ef04adbe535df61288b3cd2df4a1e3f5bdd"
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
