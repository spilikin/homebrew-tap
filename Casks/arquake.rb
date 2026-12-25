cask "arquake" do
  version "0.2.0"
  sha256 "a3b91f013521f94bd62e1a54d82ef4864ff3325bec626dc1822cacaac485b83a"

  url "https://github.com/spilikin/arquake/releases/download/v#{version}/arquake-#{version}.zip"
  name "arquake"
  desc "Modern port of the Quake engine with the original QuakeWorld physics"
  homepage "https://github.com/spilikin/arquake"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "arquake.app"
  binary "#{appdir}/arquake.app/Contents/MacOS/arquake"

  zap trash: "~/Library/Application Support/arquake"

  caveats <<~EOS
    arquake needs the data files of a Quake copy you own. It asks for their
    folder when you open it for the first time.
  EOS
end
