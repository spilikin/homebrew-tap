cask "arquake" do
  version "0.7.0"
  sha256 "c37517e5091b9fd628a1b3982d04258cac55e7a6f0ec6c04fd53f8e273882640"

  url "https://github.com/spilikin/arquake/releases/download/v#{version}/arquake-#{version}.zip"
  name "ARQuake"
  desc "Modern port of the Quake engine with the original QuakeWorld physics"
  homepage "https://github.com/spilikin/arquake"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "ARQuake.app"
  binary "#{appdir}/ARQuake.app/Contents/MacOS/arquake"

  zap trash: "~/Library/Application Support/arquake"

  caveats <<~EOS
    ARQuake needs the data files of a Quake copy you own. It asks for their
    folder when you open it for the first time.
  EOS
end
