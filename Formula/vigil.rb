class Vigil < Formula
  desc "Keep your Mac awake for a while, then let it sleep"
  homepage "https://github.com/dominik-meszaros/vigil"
  url "https://github.com/dominik-meszaros/vigil/archive/f6b560ba0ab935c47ba0cb229edae70ffe62985f.tar.gz"
  version "1.0.0"
  sha256 "36698d718a5c8380409f095c8920e992dbb1dcb5aec5872e41d154121e5012db"
  license "MIT"

  depends_on xcode: ["15.0", :build]
  depends_on :macos

  on_macos do
    depends_on macos: :sonoma
  end

  def install
    ENV["SWIFT_BUILD_FLAGS"] = "--disable-sandbox"
    system "scripts/bundle.sh", version.to_s
    prefix.install "build/Vigil.app"
  end

  def caveats
    <<~EOS
      Vigil.app was installed to:
        #{opt_prefix}/Vigil.app

      To open it:
        open #{opt_prefix}/Vigil.app

      To keep it in Applications:
        ln -sf #{opt_prefix}/Vigil.app /Applications/Vigil.app

      A signed, notarized build with automatic updates is at
      https://desktopgoods.app/apps/vigil
    EOS
  end

  test do
    assert_predicate prefix/"Vigil.app/Contents/MacOS/Vigil", :executable?
    assert_match "Vigil", shell_output("/usr/libexec/PlistBuddy -c 'Print :CFBundleName' #{prefix}/Vigil.app/Contents/Info.plist")
  end
end
