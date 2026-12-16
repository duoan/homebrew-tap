cask "macslim" do
  version "0.1.2"
  sha256 "ef7a07675473098336ef86317c330b4353ec88eda94be37bdde22e9eaac1b4b6"

  url "https://github.com/duoan/macslim/releases/download/v#{version}/MacSlim-#{version}.zip"
  name "MacSlim"
  name "Mac瘦身"
  desc "Disk cleaner for caches, uninstalled apps' leftovers and developer junk"
  homepage "https://github.com/duoan/macslim"

  depends_on macos: ">= :tahoe"

  app "MacSlim.app"
  binary "#{appdir}/MacSlim.app/Contents/Helpers/macslim"

  # Not notarized by Apple: clear the quarantine flag so macOS lets it open.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/MacSlim.app"]
  end

  zap trash: [
    "~/Library/Application Support/MacSlim",
    "~/Library/Caches/io.github.duoan.MacSlim",
    "~/Library/HTTPStorages/io.github.duoan.MacSlim",
    "~/Library/Preferences/io.github.duoan.MacSlim.plist",
    "~/Library/Saved Application State/io.github.duoan.MacSlim.savedState",
  ]
end
