cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.26.0"
  sha256 arm:   "e19fcd07cbbcd2d636fbe4fdc5cdd54acf22e5df713dadfa91dc87e99f442cbe",
         intel: "4f3bceaf14cfc3d24e35a338ce1a11bbac694da0084afc522d229901e87c89de"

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
