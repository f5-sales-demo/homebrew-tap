cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "28.1.0"
  sha256 arm:   "d21c8357728f96da112280d2ed8cfca741078bcededa3c26b56776853b322202",
         intel: "c4bf8f4d853231464e1ed5f664916ecf8270557a787ea07279dfae4ebec9d5ac"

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
