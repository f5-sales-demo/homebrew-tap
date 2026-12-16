cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.14.0"
  sha256 arm:   "dc3cfede3f8e9e7e9a4c0b3b11b1204bd1518e5ed0b255618656bc9125a21bde",
         intel: "ac833ed0a390f3650821686d064f73aa222206b85c2d3112fbcba46aa343d631"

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
