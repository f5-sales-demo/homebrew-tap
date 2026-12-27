cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "30.2.0"
  sha256 arm:   "801989f0761c34f2928846d1e83a7f273f97283360771f01c74e1004494a3f7b",
         intel: "af88e8f7f9da8ed7a6af60ce415794dbf263a3bcc5eb96a9bd6f17a016fc212d"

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
