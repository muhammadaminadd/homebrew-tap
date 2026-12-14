class Tgub < Formula
  include Language::Python::Virtualenv

  desc "Telegram userbot CLI with JSON output for scripts and AI agents"
  homepage "https://github.com/muhammadaminadd/telegram-ubot-ai"
  url "https://github.com/muhammadaminadd/telegram-ubot-ai/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "b6722067f4ecb80d18ccfc93c5cf7410a86366c2838cb3afcc45a0d23ea8cc79"
  license "MIT"

  depends_on "python@3.15"

  resource "pyaes" do
    url "https://files.pythonhosted.org/packages/44/66/2c17bae31c906613795711fc78045c285048168919ace2220daa372c7d72/pyaes-1.6.1.tar.gz"
    sha256 "02c1b1405c38d3c370b085fb952dd8bea3fadcee6411ad99f312cc129c536d8f"
  end

  resource "pyasn1" do
    url "https://files.pythonhosted.org/packages/88/7e/3c0da41061a2021cac7cd524fd57092adbe5b515e8bf9005702e366802e2/pyasn1-0.6.5.tar.gz"
    sha256 "6b11616a6bcf3a40e635f082bb232fa57b5e0dd7f517bd7ddd69ec3794508a47"
  end

  resource "rsa" do
    url "https://files.pythonhosted.org/packages/da/8a/22b7beea3ee0d44b1916c0c1cb0ee3af23b700b6da9f04991899d0c555d4/rsa-4.9.1.tar.gz"
    sha256 "e7bdbfdb5497da4c07dfd35530e1a902659db6ff241e39d9953cad06ebd0ae75"
  end

  # The 1.46.0 sdist is missing hatch_build.py and cannot be built; the pure-Python wheel works everywhere.
  resource "telethon" do
    url "https://files.pythonhosted.org/packages/82/33/30d84b58c52231ae6b3e6b918cee4a8a040338eef814e4e57217e849f18a/telethon-1.46.0-py3-none-any.whl"
    sha256 "c56e55e4a1f95fde556fe13459a542fc758e8ba501c0bf76f2fc5d8409fa81cb"
  end

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      Get api_id / api_hash at https://my.telegram.org, put them in
      ~/.config/tgub/.env as TG_API_ID and TG_API_HASH, then run:
        tgub login
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tgub --version")
    # without credentials it must refuse cleanly with exit code 2
    output = shell_output("env -u TG_API_ID -u TG_API_HASH TGUB_HOME=#{testpath} #{bin}/tgub --json me 2>&1", 2)
    assert_match "not_configured", output
  end
end
