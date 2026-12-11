cask "vidbutler-go" do
  version "6.0.2"

  on_arm do
    sha256 "23379381a9323af438a5adcae1866240441233b396912952642a442541425335"
    url "https://github.com/Shawshank01/VidButler-GO/releases/download/v#{version}/VidButler-mac-arm64-#{version}.dmg"
  end
  on_intel do
    sha256 "237366d3f2b5f6dec0d3e1a3ea90b0fc7b78dd5b6d8a4a32e783fc6d9b94971b"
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

  profile_dir = "~/Library/Application Support/VidButler-Go"
  bundle_id = "de.michifumi.vidbutler.go"
  zap trash: [
        "#{profile_dir}/.settings-*",
        "#{profile_dir}/tool-data",
        "#{profile_dir}/user-settings.json",
        "~/Library/Caches/#{bundle_id}",
        "~/Library/Preferences/#{bundle_id}.plist",
        "~/Library/Saved Application State/#{bundle_id}.savedState",
        "~/Library/WebKit/#{bundle_id}",
      ],
      rmdir: profile_dir
end
