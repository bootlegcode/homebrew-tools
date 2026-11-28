# typed: false
# frozen_string_literal: true

class Bootleg < Formula
  desc "Discover and manage your Bootleg containers"
  homepage "https://github.com/bootlegcode/bootleg-cli"
  url "https://github.com/bootlegcode/bootleg-cli/releases/download/v0.1.1/bootleg-linux-x86_64-musl"
  sha256 "9b8a7d0f6df625329dce1769e52533d8e3b967b1635b60d2d07716262a927355"
  license "BUSL-1.1"

  depends_on "fzf"
  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/bootlegcode/bootleg-cli/releases/download/v0.1.1/bootleg-macos-aarch64"
      sha256 "f020cb90d886f682379893c46ff9bb7777d0ddda72c9e3973837ef38d6fd9dac"
    end
    on_intel do
      url "https://github.com/bootlegcode/bootleg-cli/releases/download/v0.1.1/bootleg-macos-x86_64"
      sha256 "2f229f7b96a70bd601af33403989c7ccf35da557f4efaad52f2080a8c08acac2"
    end
  end

  on_linux do
    depends_on arch: :x86_64
  end

  def install
    bin.install File.basename(stable.url) => "bootleg"
    chmod 0755, bin/"bootleg"
  end

  test do
    assert_equal "bootleg #{version}", shell_output("#{bin}/bootleg --version").strip
  end
end
