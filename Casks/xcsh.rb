cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.26.1"
  sha256 arm:   "755989e94238704edf3fd2354b7cd7a7e64ef7fe0c1388172ed1217feff6bf83",
         intel: "7a8c462f450b88cac9eab19a8bcc9474968a4a16349a29af35eadee64ac020b8"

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
