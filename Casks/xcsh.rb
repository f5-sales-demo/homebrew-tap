cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "33.0.1"
  sha256 arm:   "43e4cfacb1aabaf23c6f6d1a3ba0a2e2b632dd4f223b3f8747f8e0f515739a95",
         intel: "1cf5feaf4f66dac289cd4b9c4fc74e6273b749d208a1109cce96f5d63c726b92"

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
