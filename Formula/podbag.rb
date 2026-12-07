class Podbag < Formula
  desc "Container engine with no daemon"
  homepage "https://podbag.dev/"
  version "0.5.2"
  license "Apache-2.0"

  depends_on :macos

  on_arm do
    url "https://github.com/SteelCrab/podbag/releases/download/v0.5.2/podbag-aarch64-macos"
    sha256 "04bf58b41800b356c038e3af523dc19d037cbb9782e178da93395467f49e691e"
  end

  on_intel do
    url "https://github.com/SteelCrab/podbag/releases/download/v0.5.2/podbag-x86_64-macos"
    sha256 "97340ec2bc2354824d70833d96b4bc823e4b5f814bb19b798adfe42f91884219"
  end

  def install
    executable = File.basename(stable.url)
    chmod 0755, executable
    bin.install executable => "podbag"
  end

  test do
    assert_equal "podbag #{version}", shell_output("#{bin}/podbag --version").strip
  end
end
