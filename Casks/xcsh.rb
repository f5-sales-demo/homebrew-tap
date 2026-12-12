cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.1.0"
  sha256 arm:   "6703259848b580f40d58079117c0f6fa965e9840eb86f2daf8188b5d3a4663cd",
         intel: "dd9c7fa50488ced4a61528dcf11ddf99052bc939dcd52670ec2d1035a1437b3f"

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
