cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.5.0"
  sha256 arm:   "861ce95f7af0c223977078fb665a56d5bb6735cedc7827a239f89a907cb41549",
         intel: "0dfea94b0c1ea63ab5ea683629b5807a02be6c3f6ed61c2f405f9fe06174ad4d"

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
