cask "arquake" do
  version "0.2.1"
  sha256 "d2cf0858f1872b6c371c93e68f103994b1aa70a0fb6864df346eaf8ac6e6ae63"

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
