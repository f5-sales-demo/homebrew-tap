cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.6.0"
  sha256 arm:   "121000db96385a0b23fbf90d89a42d9546740a16d64f5731f4b0422064005ff1",
         intel: "10a308f296c8cd1a1478aa7895c56bc736ec3e2545e69131839ad2d904d1d237"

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
