cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "32.0.1"
  sha256 arm:   "a4655b741e1052fcf7de5044a592099da0f1c9cfc501cfa4abfe5e01a4b3d56f",
         intel: "07fe07f2dca8de31e2e2f6b8e6bde83ecf4bac73891eac9d15688bc509fb3103"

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
