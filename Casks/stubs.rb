# Written by stubsdev/stubs's cli/release/release.sh for each release: changes here are replaced by the next one.
cask "stubs" do
  version "1.0.0"

  on_macos do
    on_arm do
      sha256 "fd993e3cb0d09f11f07fe133e8b647ccc6f03f1bfc8efbdd9c5a26b58666e7ef"
      url "https://github.com/stubsdev/cli-releases/releases/download/v#{version}/stubs_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "37112d5c3afa3cd8e4890add94c15402d069e4d45ab8ad11fd390c228fc08c47"
      url "https://github.com/stubsdev/cli-releases/releases/download/v#{version}/stubs_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "cd16278dd4c7e72869804fb47f80bc5343e14bc866978ee539b0470f9628a1ea"
      url "https://github.com/stubsdev/cli-releases/releases/download/v#{version}/stubs_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "ec3efd826bded7818fe717952269cb61e69c1631a71df4a3a046ac94c16b158f"
      url "https://github.com/stubsdev/cli-releases/releases/download/v#{version}/stubs_#{version}_linux_amd64.tar.gz"
    end
  end

  name "stubs"
  desc "Command-line tool for the Stubs Protobuf registry"
  homepage "https://stubs.dev"

  livecheck do
    skip "Released with stubs.dev"
  end

  binary "stubs"

  # The binaries aren't notarised, so the quarantine flag macOS puts on downloads is removed.
  postflight do
    if OS.mac?
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/stubs"]
    end
  end

  zap trash: "~/.config/stubs"
end
