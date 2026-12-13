class Tuck < Formula
  desc "Hide menu bar icons behind one thin line, no Screen Recording permission"
  homepage "https://github.com/dominik-meszaros/tuck"
  url "https://github.com/dominik-meszaros/tuck/archive/3ef8a433c907bc2c81c419f58fca1c9ff44a48cc.tar.gz"
  version "1.0.0"
  sha256 "4de6838e19ceee5296aa8f602c96a713b458cb8b82d190df5872101042f7dc74"
  license "MIT"

  depends_on xcode: ["15.0", :build]
  depends_on :macos

  on_macos do
    depends_on macos: :sonoma
  end

  def install
    ENV["SWIFT_BUILD_FLAGS"] = "--disable-sandbox"
    system "scripts/bundle.sh", version.to_s
    prefix.install "build/Tuck.app"
  end

  def caveats
    <<~EOS
      Tuck.app was installed to:
        #{opt_prefix}/Tuck.app

      To open it:
        open #{opt_prefix}/Tuck.app

      To keep it in Applications:
        ln -sf #{opt_prefix}/Tuck.app /Applications/Tuck.app

      A signed, notarized build with automatic updates is at
      https://desktopgoods.app/apps/tuck
    EOS
  end

  test do
    assert_predicate prefix/"Tuck.app/Contents/MacOS/Tuck", :executable?
    assert_match "Tuck", shell_output("/usr/libexec/PlistBuddy -c 'Print :CFBundleName' #{prefix}/Tuck.app/Contents/Info.plist")
  end
end
