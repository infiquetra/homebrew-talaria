class Talaria < Formula
  desc "Terminal client for the Hermes agent gateway"
  homepage "https://github.com/infiquetra/talaria"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/infiquetra/talaria/releases/download/v0.9.8/talaria-0.9.8-aarch64-apple-darwin.tar.gz"
      sha256 "5e50f08b2460b55fcc8a845db29afd170247d3e22ccf93792546c8a225a4d0db"
    end
    on_intel do
      url "https://github.com/infiquetra/talaria/releases/download/v0.9.8/talaria-0.9.8-x86_64-apple-darwin.tar.gz"
      sha256 "27dacfa67370ef7890b5115e3b27b37ec0968c5fc2742bd72c8530fe8d266166"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/infiquetra/talaria/releases/download/v0.9.8/talaria-0.9.8-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f4d39d7d12662ffff8533784c5e25d6de4af5687280a934ae0b65e5784cad8c0"
    end
    on_intel do
      url "https://github.com/infiquetra/talaria/releases/download/v0.9.8/talaria-0.9.8-x86_64-unknown-linux-musl.tar.gz"
      sha256 "262331f81c017d66def5353241870c7e416ec41196b81fc0a54d848e5bd37f74"
    end
  end

  def install
    bin.install "talaria"
  end

  def caveats
    <<~EOS
      Talaria needs a running Hermes gateway, v0.22.3 or newer.
      Run `talaria doctor` to check the connection and versions.
    EOS
  end

  test do
    assert_equal "talaria #{version}", shell_output("#{bin}/talaria --version").lines.first&.strip
  end
end
