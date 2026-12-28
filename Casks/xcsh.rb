cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "31.1.0"
  sha256 arm:   "f7f1fc8385de032c134e6b74fae3733dc9f2afba85cd213abf865f7a0745c4b8",
         intel: "b9b90e06bcfe785e0850947b9f288ab844111b1102fd84ba496ece74819945d7"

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
