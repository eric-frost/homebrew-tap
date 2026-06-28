class Stitchfs < Formula
  desc "Edit several files as one; saving splits the changes back into the originals"
  homepage "https://github.com/eric-frost/stitchfs"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eric-frost/stitchfs/releases/download/v0.4.0/stitchfs_0.4.0_darwin_arm64.tar.gz"
      sha256 "f41c40445fdebce1f1f3e55c7f219ca88c68513a7d37cce77d5545f54732c6e8"
    end
    on_intel do
      url "https://github.com/eric-frost/stitchfs/releases/download/v0.4.0/stitchfs_0.4.0_darwin_amd64.tar.gz"
      sha256 "f734b6f15057dbd9cb1ea14829707eebcc4f18e585ecb6f1680d3422cea87163"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eric-frost/stitchfs/releases/download/v0.4.0/stitchfs_0.4.0_linux_arm64.tar.gz"
      sha256 "35d881a82497f6cc69e38f66bb2a618af5cd3da9d0d44a781464b7757c1463a7"
    end
    on_intel do
      url "https://github.com/eric-frost/stitchfs/releases/download/v0.4.0/stitchfs_0.4.0_linux_amd64.tar.gz"
      sha256 "6dd5caf0e044bd049c5dac4c555e02628fd5db334ef8074757bd0629b0995089"
    end
  end

  def install
    bin.install "stitchfs"
    bin.install "packaging/stitchpath"
  end

  def caveats
    <<~EOS
      stitchfs needs FUSE at runtime:
        macOS: install macFUSE  ->  https://macfuse.github.io/
        Linux: install fuse3 via your package manager
    EOS
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/stitchfs --version")
  end
end
