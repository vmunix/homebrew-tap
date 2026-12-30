class Spawn < Formula
  desc "Sandboxed AI coding agents on macOS"
  homepage "https://github.com/vmunix/spawn"
  url "https://github.com/vmunix/spawn/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "c49e54e8d48d309edb00aabdd970a1c9a492d291257d9d4e0f23f340238fdd01"
  license "MIT"

  depends_on xcode: ["26.4", :build]
  depends_on :macos

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    system "codesign", "--force", "--sign", "-", "--timestamp=none", "--entitlements", "spawn.entitlements",
           ".build/release/spawn"
    bin.install ".build/release/spawn"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/spawn --version").strip
  end
end
