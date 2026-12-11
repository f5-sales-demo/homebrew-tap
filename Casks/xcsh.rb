cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.10.0"
  sha256 arm:   "cc832a28047009f073c08cf279cd86715bce2290bcd2e68087770a760f088d5c",
         intel: "8c913d38881219fe5a4fcb3c88cc6b361e14820c94f6aee5482c9db58d2d713e"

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
