cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "36.0.4"
  sha256 arm:   "5362233e22efa6885298091388adca0a50517db16843840aee91ea8783c84a73",
         intel: "8bc67bd73524bf0a9ffdf8dc2541b07490f77fe252e937f235d23786d3810297"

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
