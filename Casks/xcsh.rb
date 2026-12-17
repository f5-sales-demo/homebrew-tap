cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.15.1"
  sha256 arm:   "c4e8ba535926187ebac109e2de36068e17e524314d4b3bb32f89d7b727b5aa91",
         intel: "3415aa1dcbe3a976c06a2ef46d2c2406e1e4502a1027a2231617945ca7ac5fcc"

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
