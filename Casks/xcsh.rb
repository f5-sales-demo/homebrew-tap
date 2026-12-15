cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.7.3"
  sha256 arm:   "426bb76e4c8e26851abd2f9f989b08553ce84a7368d69db88f0d87ba0f9dfe09",
         intel: "13eaa6af574f745b68bdcd4897a41989a321f8f313b0b8ffe08c1eecb8d9560b"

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
