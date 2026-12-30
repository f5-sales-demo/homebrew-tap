cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "35.0.1"
  sha256 arm:   "96a6cc744431a1b140b06d083a05a5530ff7e9542d144e2131f9de61d7859ff0",
         intel: "77be6c4700c09652a56aab97852de7e1a9612445e45e23c09d4717ed133fde9f"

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
