class Serane < Formula
  desc "Fast, minimal coding agent in one C++ binary"
  homepage "https://github.com/davaughnl/Serane"
  url "https://github.com/davaughnl/Serane/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "7f89dbdfb2f49c7917d6f1f3a4c2cd466afd3cdc01a0e62b228c65bea124af08"
  license "Apache-2.0"

  depends_on "cmake" => :build
  depends_on "ninja" => :build
  uses_from_macos "curl"

  on_macos do
    depends_on macos: :ventura
  end

  def install
    # No std_cmake_args: the build downloads its pinned libraries, which Homebrew's arguments forbid.
    system "cmake", "-S", ".", "-B", "build", "-G", "Ninja",
           "-DCMAKE_BUILD_TYPE=Release", "-DCMAKE_INSTALL_PREFIX=#{prefix}"
    system "cmake", "--build", "build", "--target", "serane"
    system "cmake", "--install", "build", "--component", "serane"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/serane --version")
  end
end
