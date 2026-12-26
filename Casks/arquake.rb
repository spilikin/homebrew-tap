cask "arquake" do
  version "0.5.0"
  sha256 "c7ca58c982467d155c89c339c236f5a6b22758c396bb33858d1cc540345460aa"

  url "https://github.com/spilikin/arquake/releases/download/v#{version}/arquake-#{version}.zip"
  name "ARQuake"
  desc "Modern port of the Quake engine with the original QuakeWorld physics"
  homepage "https://github.com/spilikin/arquake"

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
