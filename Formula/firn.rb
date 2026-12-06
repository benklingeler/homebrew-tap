class Firn < Formula
  desc "Snow on the desktop, lit by the wallpaper"
  homepage "https://github.com/benklingeler/firn"
  url "https://github.com/benklingeler/firn/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "81949b6e29c1f0546cbc8e5ac61ee6598ead0dd91525fb2f6f635d6dce62de4c"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  on_macos do
    depends_on macos: :sonoma
  end

  def install
    system "./build.sh"
    prefix.install "build/Firn.app"
    (bin/"firn").write <<~SH
      #!/bin/bash
      exec open "#{opt_prefix}/Firn.app"
    SH
  end

  def caveats
    <<~EOS
      Start Firn with:
        firn
    EOS
  end

  test do
    assert_path_exists prefix/"Firn.app/Contents/MacOS/Firn"
    system "codesign", "--verify", prefix/"Firn.app"
  end
end
