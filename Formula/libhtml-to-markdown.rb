# typed: false
# frozen_string_literal: true

class LibhtmlToMarkdown < Formula
  desc "C library for HTML to Markdown conversion (FFI bindings)"
  homepage "https://github.com/xberg-io/html-to-markdown"
  version "4.0.2"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/html-to-markdown/releases/download/v4.0.2"
    sha256 cellar: :any_skip_relocation, arm64_linux: "fffc826354fa734eb5a9b4f5b72aaac4af4f5d27b18e0b4eb6c063ebc72365bf"
    sha256 cellar: :any, arm64_sequoia: "21d42b5d1a53ea6537a30757bead0c7f0c349f1ad4bb744a1567f0bb84e05e28"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f1809d50fe08c9f0394cbc3265d502156a7afaffed68df7d1c360ab94c2d198c"
  end

  # macOS is Apple Silicon only. The url stays at on_macos scope, not in an on_arm block, so
  # Homebrew's every-os/arch validation always finds a url; depends_on refuses Intel installs.
  on_macos do
    url "https://github.com/xberg-io/html-to-markdown/releases/download/v#{version}/html-to-markdown-rs-ffi-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "607955692320be48ae8cde082c0c03db296cfa6837ac3814d86ba9380ff23d12"
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/xberg-io/html-to-markdown/releases/download/v#{version}/html-to-markdown-rs-ffi-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "321072b3ee81333ac8fd03251b409e15f4b3b0e01128e7e5acf44913067fe3a3"
    end

    on_intel do
      url "https://github.com/xberg-io/html-to-markdown/releases/download/v#{version}/html-to-markdown-rs-ffi-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6137da4732322cd65beab78b686f7c6dcf616db6919eff76b2444bdffec1acb7"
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
