class Podbag < Formula
  desc "Container engine with no daemon"
  homepage "https://podbag.dev/"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://github.com/SteelCrab/podbag/releases/download/v0.6.1/podbag-aarch64-macos"
      sha256 "80ed414b32e5076d47922630f0f24fb29636e7a1f98b7e1a831b6e6a64aaf394"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/SteelCrab/podbag/releases/download/v0.6.1/podbag-aarch64-linux-musl"
      sha256 "cbb63f562a16ab37f358035b92b476b356d0ad3c24eb39320b4f4c5e2c2956b5"
    end

    on_intel do
      url "https://github.com/SteelCrab/podbag/releases/download/v0.6.1/podbag-x86_64-linux-musl"
      sha256 "c2f0046e2e0f985af2010e5ebae6ab186757fdc09eb5c8b3673a411280f241d3"
    end
  end

  def install
    executable = File.basename(stable.url)
    chmod 0755, executable
    bin.install executable => "podbag"
    generate_completions_from_executable(bin/"podbag", "completions")
  end

  def caveats
    <<~EOS
      Update with `brew upgrade podbag`. Do not use `podbag upgrade`:
      it replaces the file that Homebrew manages.
    EOS
  end

  test do
    assert_equal "podbag #{version}", shell_output("#{bin}/podbag --version").strip
  end
end
