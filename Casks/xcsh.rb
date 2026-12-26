cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "28.3.2"
  sha256 arm:   "84caff7cd8476098bb180f68c6027f1accc9c7b1a3226f09ffd579ee382adbad",
         intel: "2131d49f0969f82051d6a767299de45a2317261792eaf91f634693490649b685"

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
