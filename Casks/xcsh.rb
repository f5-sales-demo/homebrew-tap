cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.4.0"
  sha256 arm:   "f43fc020106967b6b48bad77253c807d4e89c3378b73de124fe45a5eef841d63",
         intel: "2805f09f083dd2fd3a7c9a2c21a394769c8304b8e4ec6bafdfd98b309f464306"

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
