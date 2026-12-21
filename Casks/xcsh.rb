cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.24.2"
  sha256 arm:   "89ea0f89f3744209811696eb3c4cb5bc9b15178dbeab23837827bc3ac2223545",
         intel: "c860a5c5f43021491491e9a079f08d21fb0283868e5166d09834f225e4ae72a4"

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
