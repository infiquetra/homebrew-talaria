class Talaria < Formula
  desc "Terminal client for the Hermes agent gateway"
  homepage "https://github.com/infiquetra/talaria"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/infiquetra/talaria/releases/download/v0.9.7/talaria-0.9.7-aarch64-apple-darwin.tar.gz"
      sha256 "cca0f31a57b5c607e34cdb339a6ed4d6cb5ac5efc15f9bf27a0796ac77696c15"
    end
    on_intel do
      url "https://github.com/infiquetra/talaria/releases/download/v0.9.7/talaria-0.9.7-x86_64-apple-darwin.tar.gz"
      sha256 "506a59577c57c1881eabe827f5b40d348378bda189c24a61e2754468c098241f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/infiquetra/talaria/releases/download/v0.9.7/talaria-0.9.7-aarch64-unknown-linux-musl.tar.gz"
      sha256 "287001ff930bf3b94c217a2906e7fe094115283cc2dc3f4124229480f2e612c5"
    end
    on_intel do
      url "https://github.com/infiquetra/talaria/releases/download/v0.9.7/talaria-0.9.7-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9797e8f34c7201536f7abad47e326d0e54df0f3e72dc905eb559258a73313cd5"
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
