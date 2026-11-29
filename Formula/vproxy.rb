class Vproxy < Formula
  desc "Lightweight multi-platform transparent proxy server and CLI wrapper"
  homepage "https://github.com/qtopie/vproxy"
  version "1.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/qtopie/vproxy/releases/download/v1.1.0/vproxy_darwin_arm64.tar.gz"
      sha256 "ba6a33d2e10a8a0e23ba1d817eb973a15b630033fba73704e3c7a375b9b27538"
    else
      url "https://github.com/qtopie/vproxy/releases/download/v1.1.0/vproxy_darwin_amd64.tar.gz"
      sha256 "6228440c1530c37df5e0aafb74247f43e63abd1fb86bfabc5eb57187abe671c0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/qtopie/vproxy/releases/download/v1.1.0/vproxy_linux_arm64.tar.gz"
      sha256 "67e4758aa24936b3f9744633d29026d3172bc953783a96c35428293e2490147f"
    else
      url "https://github.com/qtopie/vproxy/releases/download/v1.1.0/vproxy_linux_amd64.tar.gz"
      sha256 "f08644e20ddea46804c4eb3b7afb387c66b3b59e65d98ba6b5fa3b2ac1bb2b47"
    end
  end

  def install
    bin.install "vproxy"
  end

  test do
    assert_match "vproxy version", shell_output("#{bin}/vproxy version")
  end
end
