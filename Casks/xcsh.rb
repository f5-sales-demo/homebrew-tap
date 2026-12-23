cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.30.1"
  sha256 arm:   "7e335cedcd31f7583b1521854df2783cf15928e86972fdcf333bc454094ffba2",
         intel: "916b91234bd609e4cf0e5e1a9bc4c2881b1ccb4cedba329c392b83c0622bf052"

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
