cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.23.3"
  sha256 arm:   "39517df00f4afe674fb1b53179c5028af51d4772f61d52966ddea01686822f3a",
         intel: "f4b86cd7b646bce26eea2b96cfb7ce20ba04b5633be4aab97dd86bae53200840"

  url "https://github.com/f5-sales-demo/xcsh/releases/download/v#{version}/xcsh-darwin-#{arch}.dmg"
  name "xcsh"
  desc "AI coding agent for the terminal"
  homepage "https://github.com/f5-sales-demo/xcsh"

  executable_path = "xcsh.app/Contents/MacOS/xcsh-darwin-#{arch}"

  binary executable_path, target: "xcsh"

  postflight_steps do
    run executable_path, args: ["chrome", "recycle"], base: :staged_path,
                    sudo: false, must_succeed: false
    run executable_path, args: ["office", "recycle"], base: :staged_path,
                    sudo: false, must_succeed: false
  end
end
