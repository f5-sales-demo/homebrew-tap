cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.12.0"
  sha256 arm:   "9706b08b2cf1d8f2897bb473ad4f83013d1db6f3bbd40c9fca764864f15b782c",
         intel: "9ab4efaea93035700f4a7784624446086b5cc8472baa5dadd8b47f1ab725ce70"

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
