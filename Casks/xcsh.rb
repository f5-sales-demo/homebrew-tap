cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.9.0"
  sha256 arm:   "b9ddb7a3ebd51e6bbabbfaa9c99495913f26d39c8253ee1ddef478a771554554",
         intel: "99db191aea2e2d1342c9c1845b290a2d858ce7a531da1ce5a8b10bb190726a12"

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
