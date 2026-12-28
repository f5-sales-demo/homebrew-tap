cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "30.3.0"
  sha256 arm:   "23d02148bfb124ccdbc86451cf62c7be98641025c640a0eb7e2a96d2dd2dcee7",
         intel: "e502925788815b5f26f1a2e5c94c7d04e85f733325062b6df54a44e86c52bc4a"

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
