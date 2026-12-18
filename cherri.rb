class Cherri < Formula
  desc "Siri Shortcuts programming language"
  homepage "https://cherrilang.org/"
  license "GPL-2.0-only"

  # macOS binaries
  on_macos do
    on_arm do
      url "https://github.com/electrikmilk/cherri/releases/download/v3.0.0/cherri_darwin-arm64.zip"
      sha256 "43b92d11604a4f789435cbf699b773a219a9da651d868cd726a5989e3dd7d90f"
    end

    on_intel do
      url "https://github.com/electrikmilk/cherri/releases/download/v3.0.0/cherri_darwin-x86_64.zip"
      sha256 "5eef6a4601d569aeae29310796b6c9924130a161f6bda35eb9e657cdbc9ed603"
    end
  end

  # Linux binaries
  on_linux do
    on_arm do
      url "https://github.com/electrikmilk/cherri/releases/download/v3.0.0/cherri_linux-arm64.zip"
      sha256 "caef2c238400521fceefd9181d4a68be82afcd24316ff49d5bcaa3e4719e3f63"
    end

    on_intel do
      url "https://github.com/electrikmilk/cherri/releases/download/v3.0.0/cherri_linux-x86_64.zip"
      sha256 "579af146b249740217b82dfcb27f6ed0248ec5ac768f123b922dca01e7cf665e"
    end
  end

  def install
    bin.install "cherri"
  end

  test do
    system "#{bin}/cherri", "-v"
  end
end
