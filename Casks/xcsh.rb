cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.28.1"
  sha256 arm:   "c2cd6b945dae5ae2db117a8972b072814139602fe3de6e541bcb0a1453af2aab",
         intel: "023bc4eb50fa8dac8385a15d19f7c3ff1214fdf1740dc90fa87393df0c825ef1"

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
