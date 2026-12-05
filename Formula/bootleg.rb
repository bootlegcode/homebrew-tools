# typed: false
# frozen_string_literal: true

class Bootleg < Formula
  desc "Discover and manage your Bootleg containers"
  homepage "https://github.com/bootlegcode/bootleg-cli"
  url "https://github.com/bootlegcode/bootleg-cli/releases/download/v0.1.4/bootleg-linux-x86_64-musl"
  sha256 "ea655d2ed400b36d56adc02a605b1de815d8c7c678a30f4fc2969f01013a2d92"
  license "BUSL-1.1"

  depends_on "fzf"
  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/bootlegcode/bootleg-cli/releases/download/v0.1.4/bootleg-macos-aarch64"
      sha256 "f1ec870249f0f585732ae08648189ab16240dc4eadab29c30253ddfafebb7380"
    end
    on_intel do
      url "https://github.com/bootlegcode/bootleg-cli/releases/download/v0.1.4/bootleg-macos-x86_64"
      sha256 "4d07540196832d9356a5dda117e473240d617da7a7e753b0a1ef7ee1010b7d98"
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
