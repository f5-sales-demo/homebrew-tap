cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "30.4.0"
  sha256 arm:   "4c2ca67880b732d04eb5554aebc6875cd9949cb42a2b63928aa2b33802cf12d6",
         intel: "f0e2e728bd1ecec1e1bcb1ff6b1129817c4da57d250c55279bf945406c1a750f"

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
