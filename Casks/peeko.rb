cask "peeko" do
  version "0.29.0"
  sha256 "d29472e8ef41feec8c3ac5fe90a06e92465c356c5c099e2aded46786bbb2982d"

  url "https://github.com/dqdq4197/peeko/releases/download/v#{version}/Peeko-#{version}.zip"
  name "Peeko"
  desc "Menu bar screen capture, recording and annotation app"
  homepage "https://github.com/dqdq4197/peeko"

  depends_on macos: :sonoma

  app "Peeko.app"

  uninstall quit: "io.github.dqdq4197.peeko"

  # The capture library stays in ~/Library/Application Support/Peeko on purpose.
  zap trash: "~/Library/Preferences/io.github.dqdq4197.peeko.plist"

  caveats <<~EOS
    Allow Peeko in System Settings > Privacy & Security > Screen Recording,
    then reopen it.
  EOS
end
