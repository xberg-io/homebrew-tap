# typed: false
# frozen_string_literal: true

class LibhtmlToMarkdown < Formula
  desc "C library for HTML to Markdown conversion (FFI bindings)"
  homepage "https://github.com/xberg-io/html-to-markdown"
  version "4.3.1"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/html-to-markdown/releases/download/v4.3.1"
    sha256 cellar: :any_skip_relocation, arm64_linux: "dd9d7e51012e52ddc9a3091862c5e89003fcb38c45ccd3a03559807cd4285b68"
    sha256 cellar: :any, arm64_sequoia: "a66af63a5dfa00bab7f06ba8b723172dcd17df07dd9821e64ef7fd316173801d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0621ae6f763adfe69c6377419158ea399131bce6730370f6685cdeff529a17e7"
  end

  # macOS is Apple Silicon only. The url stays at on_macos scope, not in an on_arm block, so
  # Homebrew's every-os/arch validation always finds a url; depends_on refuses Intel installs.
  on_macos do
    url "https://github.com/xberg-io/html-to-markdown/releases/download/v#{version}/html-to-markdown-rs-ffi-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "62f793693d36ba363493c7a7f613467e6b0896f3f2ada779549f0f9a5744a3af"
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/xberg-io/html-to-markdown/releases/download/v#{version}/html-to-markdown-rs-ffi-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bf90cf88bc04b44344775039cd362e61e6fc37050ab14e95a12b0bb3015a009b"
    end

    on_intel do
      url "https://github.com/xberg-io/html-to-markdown/releases/download/v#{version}/html-to-markdown-rs-ffi-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "325b58cbf7ce7dcbde56b35176015b41e5d98b3925ae8266355fa3029552a61b"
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
