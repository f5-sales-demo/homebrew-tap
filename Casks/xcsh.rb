cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.30.0"
  sha256 arm:   "6e9d6b526aff13b4ac3e4987b1c24832f4a4533af94748195c7c6b2b45831ba1",
         intel: "ed5ea882e5cf0f56f40beb4aaaf45cfb4c3f613608a9bfe937ce41c626afc3d7"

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
