cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "31.0.0"
  sha256 arm:   "f6a454d9c988dc6435acd81833b010a1e6b68f002e5c3cd2144bd06c99a4f865",
         intel: "b6142b26fec9301d3e18855d5c197c2d9dc63867f5d69aa60cfbdacf80d964f6"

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
