class Skein < Formula
  desc "Terminal that shows which coding agent needs you"
  homepage "https://skein.synode.dev"
  url "https://github.com/benklingeler/skein/releases/download/v0.2/Skein-0.2.tar.gz"
  sha256 "cb63e1303cec3800e8a2bb7699afb78eefa9c5f7c2eb52d2b6f436529274be15"
  license "MIT"

  depends_on :macos

  on_macos do
    depends_on macos: :sequoia
  end

  def install
    prefix.install "Skein.app"
    (bin/"skein").write <<~SH
      #!/bin/bash
      exec open -a "#{opt_prefix}/Skein.app" "$@"
    SH
  end

  def caveats
    <<~EOS
      Start Skein with:
        skein
      Quit it before you upgrade.
    EOS
  end

  test do
    system "codesign", "--verify", "--strict", prefix/"Skein.app"
    assert_match "sk", shell_output("#{prefix}/Skein.app/Contents/MacOS/sk --help")
  end
end
