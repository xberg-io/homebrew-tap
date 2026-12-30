# typed: false
# frozen_string_literal: true

class LibtsPack < Formula
  desc "C library for tree-sitter language pack (FFI bindings)"
  homepage "https://github.com/xberg-io/tree-sitter-language-pack"
  version "2.4.0"
  license "MIT"

  bottle do
    root_url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v2.4.0"
    sha256 cellar: :any_skip_relocation, arm64_linux: "8c92701f30312d2df457c6cc8c95e8cc6a0c57ff4747bef460cbd05c9c997977"
    sha256 cellar: :any, arm64_sequoia: "c2e8b565077684f391bc951c024a4fa6131312457b56f38052573873f47fec69"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "46f21f6d150fbd80bbc2e2260ac26a944425dbdcd9781ba37d551120a36bf980"
  end

  on_macos do
    depends_on arch: :arm64

    url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/tree-sitter-language-pack-ffi-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "4c8634b32b6eb8212002a73f53cba84e1a45741b2c412274dcac9f1f7b4be64d"
  end

  on_linux do
    on_arm do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/tree-sitter-language-pack-ffi-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d0977456752e8a811464f99d751d80a9e269641f3a71d5a1bcad23b4686cad4"
    end

    on_intel do
      url "https://github.com/xberg-io/tree-sitter-language-pack/releases/download/v#{version}/tree-sitter-language-pack-ffi-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "690462ce7513358bf0d243ae34ef722bb8a19c30d3a03b41824dcca03a6824c7"
    end
  end

  def install
    include.install Dir["include/*.h"]

    if OS.mac?
      lib.install Dir["lib/*.dylib"]
    elsif OS.linux?
      lib.install Dir["lib/*.so"]
    end
    lib.install Dir["lib/*.a"]

    (lib / "pkgconfig").install "share/pkgconfig/tree-sitter-language-pack.pc"

    inreplace lib / "pkgconfig/tree-sitter-language-pack.pc", /prefix=.*/, "prefix=#{prefix}"

    (lib / "cmake/tree-sitter-language-pack").install Dir["lib/cmake/tree-sitter-language-pack/*"]
  end

  test do
    (testpath / "test.c").write <<~C
      #include <ts_pack.h>
      #include <stdio.h>
      int main(void) {
          /* Smoke: verify a known symbol resolves at link time. */
          (void) ts_pack_available_languages;
          printf("ts_pack OK\\n");
          return 0;
      }
    C

    system ENV.cc, "test.c", "-o", "test",
           "-I#{include}", "-L#{lib}", "-lts_pack_core_ffi"
    assert_match "ts_pack OK", shell_output("./test")
  end
end
