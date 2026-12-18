cask "quickdoc" do
  version "1.8.4"
  sha256 "cd393e09ba9a12031a7955b68b160148af4da5f3e3900a8fe54f5ae7f2e3b6f4"

  url "https://github.com/SkyImplied/QuickDoc/releases/download/v#{version}/QuickDoc-#{version}.dmg"
  name "QuickDoc"
  desc "Create common files directly from Finder context menu and toolbar"
  homepage "https://github.com/SkyImplied/QuickDoc"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "QuickDoc.app"

  uninstall quit: [
    "com.skyimplied.QuickDoc",
    "com.skyimplied.QuickDoc.FinderSync",
    "com.skyimplied.QuickDoc.LoginItem",
  ]

  zap trash: [
    "~/Library/Application Support/QuickDoc",
    "~/Library/Containers/com.skyimplied.QuickDoc.FinderSync",
    "~/Library/Preferences/com.skyimplied.QuickDoc.plist",
  ]

  caveats <<~EOS
    QuickDoc is currently ad-hoc signed and not notarized with an Apple Developer ID.
    If macOS blocks launching it, allow it in System Settings > Privacy & Security,
    or install with `--no-quarantine`.

    After installation, open QuickDoc and enable QuickDocFinderSync in:
      System Settings > Privacy & Security > Extensions (or Login Items & Extensions)
  EOS
end
