class Rar < Formula
  desc "Create and extract RAR archives"
  homepage "https://www.rarlab.com/"
  version "7.23"
  license :cannot_represent

  on_arm do
    url "https://www.rarlab.com/rar/rarmacos-arm-723.tar.gz"
    sha256 "68b393c000758d477fde43c955ff7542f12f76f3f5e87cdda923152fc791bd4d"
  end

  on_intel do
    url "https://www.rarlab.com/rar/rarmacos-x64-723.tar.gz"
    sha256 "da1fb3c3d7748136c9b369b683d574b372cb1ed049a634a81f85d93918346d8f"
  end

  livecheck do
    url "https://www.rarlab.com/download.htm"
    regex(/>RAR for macOS ARM(?:64)?\s+(\d+(?:\.\d+)+)</i)
  end

  depends_on :macos

  def install
    bin.install "rar", "unrar"
    lib.install "default.sfx"
    etc.install "rarfiles.lst"
    doc.install Dir["*.txt"], "order.htm"
  end

  test do
    (testpath/"input.txt").write("archive contents\n")
    system bin/"rar", "a", "sample.rar", "input.txt"
    system bin/"unrar", "x", "sample.rar", "output/"
    assert_equal (testpath/"input.txt").read, (testpath/"output/input.txt").read
  end
end
