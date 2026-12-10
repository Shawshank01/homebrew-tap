cask "vidbutler-go" do
  version "6.0.0"

  on_arm do
    sha256 "2cf8ce73b83b0697a616a0a70e1b7987c013b363141520732095962344470b65"
    url "https://github.com/Shawshank01/VidButler-GO/releases/download/v#{version}/VidButler-mac-arm64-#{version}.dmg"
  end
  on_intel do
    sha256 "29748af131cae1f7d5ca5e882f7e7684b704ecae8d6cd60723ec34c3ce3ce3d2"
    url "https://github.com/Shawshank01/VidButler-GO/releases/download/v#{version}/VidButler-mac-x64-#{version}.dmg"
  end

  name "VidButler Go"
  desc "Video downloader and media processor using yt-dlp and FFmpeg"
  homepage "https://github.com/Shawshank01/VidButler-GO"

  depends_on macos: :ventura

  # Use a separate installation path so the Electron cask can stay installed.
  app "VidButler.app", target: "VidButler Go.app"

  # The release is ad hoc signed. Clear quarantine only on the app installed by this cask.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/VidButler Go.app"]
  end
end
