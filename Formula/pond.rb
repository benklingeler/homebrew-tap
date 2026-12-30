class Pond < Formula
  desc "Animated pixel pond with ducks as wallpaper and screen saver"
  homepage "https://github.com/benklingeler/pond"
  url "https://github.com/benklingeler/pond/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "de7b1521570bb387dea93dd0d74c8da2b92b6a02b1bccf5c947954e8ce134124"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  on_macos do
    depends_on macos: :sequoia
  end

  def install
    # Homebrew has a sandbox of its own, and the one of Swift does not start inside it.
    system "scripts/build.sh", "--disable-sandbox"
    prefix.install ".build/Pond.app", ".build/Pond.saver"
    (bin/"pond").write <<~SH
      #!/bin/bash
      case "${1:-}" in
        "") exec open "#{opt_prefix}/Pond.app" ;;
        saver)
          savers="$HOME/Library/Screen Savers"
          mkdir -p "$savers" && ditto "#{opt_prefix}/Pond.saver" "$savers/Pond.saver" || exit 1
          echo "Installed. Now choose Pond in System Settings under Screen Saver, Other."
          ;;
        *)
          echo "usage: pond          start Pond" >&2
          echo "       pond saver    install or update the screen saver" >&2
          exit 2
          ;;
      esac
    SH
  end

  def caveats
    <<~EOS
      Start Pond with:
        pond
      Install the screen saver, and update it after an upgrade, with:
        pond saver

      While Pond runs, it replaces your wallpaper with a plain picture. Quit it
      from the duck in the menu bar before you upgrade or uninstall, and it puts
      your wallpaper back.
    EOS
  end

  test do
    system "codesign", "--verify", "--strict", prefix/"Pond.app"
    system "codesign", "--verify", "--strict", prefix/"Pond.saver"
    system prefix/"Pond.app/Contents/MacOS/Pond", "--snapshot", testpath/"pond.png", "night"
    assert_path_exists testpath/"pond.png"
  end
end
