cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.8.1"
  sha256 arm:   "b44ecfd611c08d1b6279f3c29b544930422283a5e7366f9be69f5b0a486c87e5",
         intel: "b6726ca21f51e6656b7c9938c8ce8c9143c7431fe9c915cdc39d325ec682bb80"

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
