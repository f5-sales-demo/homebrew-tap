cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.8.2"
  sha256 arm:   "e86e65e1669d10d5e2d6df38fdeeb5b95b495ccac53449138f98b69903cbc1ad",
         intel: "955eebfd3800d2548ffed96ca5b93f038675ddf8e1550cfbb6655202074c2ea2"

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
