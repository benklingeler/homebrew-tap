class Skein < Formula
  desc "Terminal that shows which coding agent needs you"
  homepage "https://skein.synode.dev"
  url "https://github.com/benklingeler/skein/releases/download/v0.3.0/Skein-0.3.0.tar.gz"
  sha256 "72e511f29468b604bb9e561f9d2e9f62f96240b11deb022ba798e0ecaa501c04"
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
