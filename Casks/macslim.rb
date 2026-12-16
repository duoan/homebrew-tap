cask "macslim" do
  version "0.1.0"
  sha256 "394a38aa6b4674ebed5e14aa199cc7a31b85f9cac21e872d6a99596e613aa663"

  url "https://github.com/duoan/macslim/releases/download/v#{version}/MacSlim-#{version}.zip"
  name "MacSlim"
  name "Mac瘦身"
  desc "Disk cleaner for caches, uninstalled apps' leftovers and developer junk"
  homepage "https://github.com/duoan/macslim"

  depends_on macos: ">= :tahoe"

  app "MacSlim.app"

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
