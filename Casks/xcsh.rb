cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "34.1.1"
  sha256 arm:   "d987b81acead1402db74388de124e5f9bba0c7757b3ae9948196dc5772d51f68",
         intel: "1cb649cc75035f6dc871c0a17fedca5962a9054b36bb6f2cc3fa696ba2f10536"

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
