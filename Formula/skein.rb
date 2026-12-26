class Skein < Formula
  desc "Terminal that shows which coding agent needs you"
  homepage "https://skein.synode.dev"
  url "https://github.com/benklingeler/skein/releases/download/v0.1/Skein-0.1.tar.gz"
  sha256 "46eeea68aec8e20aca8d5217511d4ba74dcf4b4b46cb43878d748c28c2cc7dce"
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
