cask "ytk" do
  version "1.2.0"
  sha256 "5ec09011ff75cbf762d7bce842d12dd88f698768a70ce26e2f924aef01f7ecfa"

  url "https://github.com/shin13/yt-archive-kit/releases/download/v#{version}/YTK-v#{version}-macos-arm64.zip"
  name "YTK"
  desc "Native macOS app for archiving YouTube videos, Shorts, playlists, and MP3"
  homepage "https://github.com/shin13/yt-archive-kit"

  depends_on macos: ">= :sonoma"
  depends_on arch: :arm64

  app "YTK.app"

  zap trash: "~/Library/Application Support/YTK"

  caveats <<~EOS
    YTK releases are ad-hoc signed. If macOS Gatekeeper blocks the first launch, run:
      xattr -dr com.apple.quarantine /Applications/YTK.app
  EOS
end
