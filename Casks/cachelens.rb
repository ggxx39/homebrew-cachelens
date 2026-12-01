cask "cachelens" do
  version "0.4.0"
  sha256 "b05398437b997048b0ba01ee40943d54603d9e0b19b48efafac0023c031f4ec0"

  url "https://github.com/ggxx39/cachelens/releases/download/v#{version}/CacheLens.dmg"
  name "CacheLens"
  desc "Open-source AI developer tool state and cache inspector"
  homepage "https://getcachelens.pages.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false
  depends_on macos: :sonoma

  app "CacheLens.app"
  binary "#{appdir}/CacheLens.app/Contents/MacOS/cachelens-cli", target: "cachelens"

  zap trash: [
    "~/Library/Application Support/CacheLens",
    "~/Library/Caches/com.ggxx39.cachelens",
  ]
end
