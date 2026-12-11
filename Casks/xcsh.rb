cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.11.0"
  sha256 arm:   "aefce77927f19df91e8bd06188e9a9cd09497af89d2065034b366e439751f755",
         intel: "cd620d107f40b1e46001fe40c2faaa3f7c60a0b2e40db16bf55b6f5be9c1dac5"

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
