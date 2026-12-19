cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.21.0"
  sha256 arm:   "82f78eb467446a961f342c2c29a9e2443a150879566a9a8d0c4c21563367555e",
         intel: "2046db569d56f7b95bfc8dfebd907fac872401f98bfca554ed86e0a5d63b7de8"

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
