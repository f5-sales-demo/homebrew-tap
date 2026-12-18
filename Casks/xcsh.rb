cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.17.1"
  sha256 arm:   "0ad2142d19fd7b120713e1810dad98e40d8ceaa7cc03f5ef90bc079f36d61c2b",
         intel: "7f289ac877330d4495db9e7b3f65855e05de00a081d0cb7fea89a954af2c6978"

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
