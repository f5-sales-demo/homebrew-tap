cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "35.2.0"
  sha256 arm:   "3ffd814899b5e5fb7ac9d90cc7778622b2c434593fc6e83f5032ddc39601f791",
         intel: "0282aaa87e4082d2a513c9cd05ace0ef0dfbdd6c01a391b8f71d2a9850f6769c"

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
