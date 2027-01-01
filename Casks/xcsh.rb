cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "35.6.2"
  sha256 arm:   "961ff51fe7f81cf31074d63474cd6c0cab71b7bb5834f69f9e5cc978b70be806",
         intel: "0330c422551f2110ff3f0692437e52bf272af0153fcc2cb2df0f1b4de455ff4b"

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
