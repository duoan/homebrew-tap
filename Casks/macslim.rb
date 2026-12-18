cask "macslim" do
  version "0.1.4"
  sha256 "2ede053d7232365017ca040a646b2b85751bd579241348686591255196931535"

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
    "~/Library/Application Support/Deep Clean",
    "~/Library/Application Support/MacSlim",
    "~/Library/Caches/io.github.duoan.MacSlim",
    "~/Library/HTTPStorages/io.github.duoan.MacSlim",
    "~/Library/Preferences/io.github.duoan.MacSlim.plist",
    "~/Library/Saved Application State/io.github.duoan.MacSlim.savedState",
  ]
end
