# typed: false
# frozen_string_literal: true

class Bootleg < Formula
  desc "Discover and manage your Bootleg containers"
  homepage "https://github.com/bootlegcode/bootleg-cli"
  url "https://github.com/bootlegcode/bootleg-cli/releases/download/v0.1.2/bootleg-linux-x86_64-musl"
  sha256 "6450883ef17aff92dc77ad84dda4b8340853babe023ef363dab763fbb22b4b81"
  license "BUSL-1.1"

  depends_on "fzf"
  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/bootlegcode/bootleg-cli/releases/download/v0.1.2/bootleg-macos-aarch64"
      sha256 "9a994751a135533c364b3e1b0bbb392ad6c7ea0ec0951f5db1f37689d2dd11ab"
    end
    on_intel do
      url "https://github.com/bootlegcode/bootleg-cli/releases/download/v0.1.2/bootleg-macos-x86_64"
      sha256 "e35dcca8bc8de3668eae172400cf4c51f13a3edc0eee570966d0f18d9c8ae7a4"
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
