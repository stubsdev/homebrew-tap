# Written by stubsdev/stubs's cli/release/release.sh for each release: changes here are replaced by the next one.
cask "stubs" do
  version "1.0.1"

  on_macos do
    on_arm do
      sha256 "191d1dcb65cd232124074916f6f1a7a8e7cfadbe2007edbc6a2adb1364600a72"
      url "https://github.com/stubsdev/cli-releases/releases/download/v#{version}/stubs_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "5694b3bc4dafed7e6246ab98bc1b457b05bb6310b204c0cfe4bd5a27a297bb99"
      url "https://github.com/stubsdev/cli-releases/releases/download/v#{version}/stubs_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "22a6978de99302336b7316ce9b81d3d151d4a5c8a1380ca8be44b075b5ee8c9f"
      url "https://github.com/stubsdev/cli-releases/releases/download/v#{version}/stubs_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "c56c3a92a7d1b9de3143fc91eb8d40a4f7876c34c38464575607cdd6801d5e81"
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
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/stubs"], must_succeed: false
    end
  end

  zap trash: "~/.config/stubs"
end
