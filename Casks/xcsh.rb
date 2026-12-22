cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.28.0"
  sha256 arm:   "3e96ce90cc6582e3a5d72e626053b768f7d43431f8a8128af9fd68aa5e00e9da",
         intel: "d8c4486fe17ef1f987dd7466a56f8233730da1087a16009c08d29d1e3509e189"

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
