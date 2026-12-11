cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.9.2"
  sha256 arm:   "e09301cb30dc000962e2925de503b8aeacb8420567d003f0768660fd5d9a989d",
         intel: "590bffd32d408b4b67010cce3fa0280e33efca5cf6ed7fba40486b8c146b57a7"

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
