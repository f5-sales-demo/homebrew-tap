cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.27.2"
  sha256 arm:   "7578f2451f902dd58a3eb70fd49b25ed078ebb7a055048e6cd4721d9c78b37fd",
         intel: "2c74f1581f04f32f6b887e9df66d3f0da4a19929e4697489a0d0f5b60017c371"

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
