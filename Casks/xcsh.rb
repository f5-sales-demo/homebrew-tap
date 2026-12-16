cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.11.1"
  sha256 arm:   "7707c163103469e65006fe5b4c60322facd81323e83381800f24e3d9182c8e4f",
         intel: "c7ee92abc64881cd03194ad81d5214bbcc8feeab573d82c5053c4d46f07e37e7"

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
