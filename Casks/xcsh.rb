cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.18.1"
  sha256 arm:   "63a41e5a502afab2eedfae3ab80d0466b1f32c0afb5daddd38a83502b09ed35e",
         intel: "6282f15ec3a96b76e82b8c4b52cb5acd1ded36408f8ba101c95b17e2a8ff83a2"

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
