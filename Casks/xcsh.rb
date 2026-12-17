cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.15.0"
  sha256 arm:   "f87f30724e075a2975f54bed7eea526680f0d871e6868025b33e28d159a1b01c",
         intel: "690c14e63673806fcc9f8cda602ef07132c2b4179a1f1bddc5db8975760fd8de"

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
