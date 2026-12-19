cask "silknest" do
  version "1.5.0"
  sha256 "42778bdeb1e939887ecad1caff7e406b37510e0268a03a1be30a63335d7ca740"

  url "https://github.com/shxwat/silknest/releases/download/v#{version}/SilkNest-#{version}.dmg"
  name "SilkNest"
  desc "Covers private details in screenshots and PDFs before you share them"
  homepage "https://silknest.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # SilkNest updates itself (signed updates from silknest.app).
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "SilkNest.app"

  uninstall quit:       "studio.webber.spider",
            login_item: "SilkNest"

  zap trash: [
    "~/Library/Application Support/SilkNest",
    "~/Library/Caches/studio.webber.spider",
    "~/Library/HTTPStorages/studio.webber.spider",
    "~/Library/Preferences/studio.webber.spider.plist",
  ]

  caveats <<~EOS
    SilkNest is not notarized by Apple yet, so macOS blocks the first launch:
      1. Open SilkNest once and click "Done" when macOS says it can't be checked.
      2. Open System Settings → Privacy & Security, scroll down and click "Open Anyway".
    After that it opens normally. Releases are signed with SilkNest's own certificate
    and every download has a published SHA-256 (see https://github.com/shxwat/silknest/releases).

    Optional: for 1-click paste, allow SilkNest in System Settings → Privacy & Security → Accessibility.
  EOS
end
