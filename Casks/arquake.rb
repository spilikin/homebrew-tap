cask "arquake" do
  version "0.4.0"
  sha256 "eebae0833ed1f6c4fd36f8dd06fce75f419bd8bfb6d9307c492917a7457789b5"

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
