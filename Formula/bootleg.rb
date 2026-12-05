# typed: false
# frozen_string_literal: true

class Bootleg < Formula
  desc "Discover and manage your Bootleg containers"
  homepage "https://github.com/bootlegcode/bootleg-cli"
  url "https://github.com/bootlegcode/bootleg-cli/releases/download/v0.1.3/bootleg-linux-x86_64-musl"
  sha256 "1f9ca05576e72a641a6abbb03d553da5a9a8aaac730f2db2443fec136fb88a73"
  license "BUSL-1.1"

  depends_on "fzf"
  uses_from_macos "git"

  on_macos do
    on_arm do
      url "https://github.com/bootlegcode/bootleg-cli/releases/download/v0.1.3/bootleg-macos-aarch64"
      sha256 "ee3394a701e3efac2582441c43b16b21bddd3eedded685ba5e0116468b6a5949"
    end
    on_intel do
      url "https://github.com/bootlegcode/bootleg-cli/releases/download/v0.1.3/bootleg-macos-x86_64"
      sha256 "234cd92d99757dfa58331f43bc5904cb589ef2ee5234a9327eb8d13300df7c67"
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
