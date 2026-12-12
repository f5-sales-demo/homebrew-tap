cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.0.4"
  sha256 arm:   "34c1c1995f7707d601443c1c06bc3a5aab9654ed769f0cfe20b8d8123117d9ba",
         intel: "d782268e6b475d693cc0d3975cc74b9a8eabb3cd65ac3e75195d82b86f765b4b"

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
