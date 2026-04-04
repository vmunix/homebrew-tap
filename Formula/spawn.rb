class Spawn < Formula
  desc "Sandboxed AI coding agents on macOS"
  homepage "https://github.com/vmunix/spawn"
  url "https://github.com/vmunix/spawn/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "925aa521e3d2bb24608665cb424daf9a4055aa84b7ce6038ea1520af711f0911"
  license "MIT"

  depends_on xcode: ["16.0", :build]
  depends_on :macos

  def install
    system "swift", "build", "-c", "release", "--disable-sandbox"
    bin.install ".build/release/spawn"
  end

  test do
    assert_match "Sandboxed AI coding agents", shell_output("#{bin}/spawn --help 2>&1")
  end
end
