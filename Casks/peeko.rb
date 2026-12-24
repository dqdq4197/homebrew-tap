cask "peeko" do
  version "0.18.0"
  sha256 "ceafb30a05ed3ff7756de70ede6e241f84404e91b5dcf175039a956d8d1e0b35"

  url "https://github.com/dqdq4197/homebrew-tap/releases/download/peeko-#{version}/Peeko-#{version}.zip"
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
