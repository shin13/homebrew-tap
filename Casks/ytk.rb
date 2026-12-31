cask "ytk" do
  version "1.3.0"
  sha256 "327408849b20953d8e40d7b8d8d10120e4db853803aea0562e9e5947678192fa"

  url "https://github.com/shin13/yt-archive-kit/releases/download/v#{version}/YTK-v#{version}-macos-arm64.zip"
  name "YTK"
  desc "Native macOS app for archiving YouTube videos, Shorts, playlists, and MP3"
  homepage "https://github.com/shin13/yt-archive-kit"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "YTK.app"

  zap trash: "~/Library/Application Support/YTK"

  caveats <<~EOS
    YTK releases are ad-hoc signed. If macOS Gatekeeper blocks the first launch, run:
      xattr -dr com.apple.quarantine /Applications/YTK.app
  EOS
end
