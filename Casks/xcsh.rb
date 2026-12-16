cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.14.1"
  sha256 arm:   "86a3352ca156896d60489aef94139e4308f149921f1c36a0f994c578ebe5ce1e",
         intel: "d2ba974ef7666d0688beef53f3d04cbebdc17a0e3296b74cd88710d5b6dfd47e"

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
