class Cryptobar < Formula
  desc "Real-time cryptocurrency prices in your macOS menu bar"
  homepage "https://colin-nian.github.io/cryptobar/"
  url "https://github.com/colin-nian/cryptobar/releases/download/v1.2.0/CryptoBar-v1.2.0-macOS.zip"
  sha256 "1b9ba7823a2b82bd6a32f1e7945f412d43a7fb5d84b5ed7f857f78d6378f3a48"
  version "1.2.0"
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
