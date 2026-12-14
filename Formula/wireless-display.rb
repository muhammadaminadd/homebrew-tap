class WirelessDisplay < Formula
  desc "60 FPS low-latency wireless second monitor for macOS to Windows or any browser"
  homepage "https://github.com/muhammadaminadd/wireless-display"
  url "https://github.com/muhammadaminadd/wireless-display/releases/download/v1.0.0/wireless-display-macos-universal.zip"
  version "1.0.0"
  sha256 "704300686135f4d906bf1807e547072cce4c1657a6468a89e244f02dbba37c0e"
  license "MIT"

  depends_on :macos
  depends_on macos: :ventura

  def install
    libexec.install "mac-sender", "mac-capture"
    # mac-sender looks for mac-capture next to its own path, so exec it from libexec, not via a symlink
    (bin/"wireless-display").write_env_script libexec/"mac-sender", {}
  end

  def caveats
    <<~EOS
      Run `wireless-display`, then open the printed URL in Edge/Chrome on the other screen.
      First run: allow your terminal under
        System Settings -> Privacy & Security -> Screen Recording
    EOS
  end

  test do
    assert_match "http-port", shell_output("#{bin}/wireless-display -h 2>&1")
  end
end
