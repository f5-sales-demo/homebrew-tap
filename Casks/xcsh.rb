cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.7.0"
  sha256 arm:   "5d349e54eb1d2b58a114fd14928636bde984c171fea6ae507b005ffd321ca4df",
         intel: "f1d4d741252d1128c591e7c57d829d228bc6f09f1b9a6a7bd4144a106410478a"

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
