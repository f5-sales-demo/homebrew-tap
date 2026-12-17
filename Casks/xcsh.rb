cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.15.2"
  sha256 arm:   "3979473ed768dd73ecce443945b4ae43f3f4dd4d13d69198cc6a84586b9fb574",
         intel: "f899014ae577181dd3622a1f0641db6278a0c281b57391b02bab25d83ab919b5"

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
