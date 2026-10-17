class SingleFileCli < Formula
  desc "Save web pages as self-contained HTML files"
  homepage "https://github.com/gildas-lormeau/single-file-cli"
  url "https://github.com/gildas-lormeau/single-file-cli/releases/download/v2.18.3/single-file-aarch64-apple-darwin"
  sha256 "b6e862d028de4a98309bf2892513cf5f5ece6b9546ff4d04679888e9a008b534"
  license "AGPL-3.0-or-later"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "single-file-aarch64-apple-darwin" => "single-file"
  end

  def caveats
    <<~EOS
      SingleFile requires Chrome or a Chromium-based browser.
      Use --browser-executable-path if your browser is not found automatically.
      Firefox is also supported with --browser-engine firefox.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/single-file --version").strip
    assert_match "single-file [url] [output]", shell_output("#{bin}/single-file --help")
  end
end
