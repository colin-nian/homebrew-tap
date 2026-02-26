class Cryptobar < Formula
  desc "Real-time cryptocurrency prices in your macOS menu bar"
  homepage "https://colin-nian.github.io/cryptobar/"
  url "https://github.com/colin-nian/cryptobar/releases/download/v1.1.0/CryptoBar-v1.1.0-macOS.zip"
  sha256 "ff39645156b99b80b42ed9d09efae9caa22256bf5aee9d06fb95d509a55c4236"
  version "1.1.0"
  license "MIT"

  depends_on :macos

  def install
    prefix.install "CryptoBar.app"
  end

  def post_install
    system "ln", "-sf", "#{prefix}/CryptoBar.app", "/Applications/CryptoBar.app"
  end

  def caveats
    <<~EOS
      CryptoBar.app has been linked to /Applications.
      Launch it from Applications or Spotlight.
    EOS
  end

  test do
    assert_predicate prefix/"CryptoBar.app", :exist?
  end
end
