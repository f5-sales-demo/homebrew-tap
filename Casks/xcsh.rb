cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.13.0"
  sha256 arm:   "9734f8c27237eab9c7b022b52d6eae99cd9f147446c51d19a605286795575dc7",
         intel: "f6b4d9519ac04ad23c318e5511d8aff8e2790ebb9d284efa671c35019188a2cf"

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
