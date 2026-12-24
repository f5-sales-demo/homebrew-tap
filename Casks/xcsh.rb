cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "27.2.1"
  sha256 arm:   "3e5ca4087dd68b825fed2e498d1a6b2b54295847b2f3f0763b35d697b55c563b",
         intel: "b45906b1c8c8a49a80f953c70b53c2f92c93571300e880a392cf5be5b73f82dd"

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
