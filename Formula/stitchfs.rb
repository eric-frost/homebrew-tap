class Stitchfs < Formula
  desc "Edit several files as one; saving splits the changes back into the originals"
  homepage "https://github.com/eric-frost/stitchfs"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/eric-frost/stitchfs/releases/download/v0.4.0/stitchfs_0.4.0_darwin_arm64.tar.gz"
      sha256 "748f64d3c718ecf45e0d24fbb7e141653046c525981d2f4d37eda725961f59ec"
    end
    on_intel do
      url "https://github.com/eric-frost/stitchfs/releases/download/v0.4.0/stitchfs_0.4.0_darwin_amd64.tar.gz"
      sha256 "692c8b66187eaae61c6e006bc47ceb6503e480a5d5b124d6702d915a9da56cc0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/eric-frost/stitchfs/releases/download/v0.4.0/stitchfs_0.4.0_linux_arm64.tar.gz"
      sha256 "d97632bdb87b95cdd86ccb793211f79a71cd33b6a04e5a8aed0e926cb273f164"
    end
    on_intel do
      url "https://github.com/eric-frost/stitchfs/releases/download/v0.4.0/stitchfs_0.4.0_linux_amd64.tar.gz"
      sha256 "43a8d9e5e47ecf7354acf16c2cad1466cd1a8374f528ac6bd6d2c62a5898bca8"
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
