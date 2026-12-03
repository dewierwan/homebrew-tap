class KeepAwake < Formula
  desc "Menu bar app that keeps a MacBook awake for a set time, lid open or closed"
  homepage "https://github.com/dewierwan/keep-awake"
  url "https://github.com/dewierwan/keep-awake/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "087ee71f7784c9c2b12e51867c4dc81aa3e7935aa0bccd07ed97bcbe9872db5e"
  license "MIT"
  head "https://github.com/dewierwan/keep-awake.git", branch: "main"

  depends_on macos: :ventura

  def install
    # SwiftPM's own sandbox cannot run inside Homebrew's build sandbox.
    ENV["SWIFT_BUILD_FLAGS"] = "--disable-sandbox"
    system "Scripts/build-app.sh"
    prefix.install "build/Keep Awake.app"

    (bin/"keep-awake").write <<~SH
      #!/bin/bash
      exec "#{opt_prefix}/Keep Awake.app/Contents/MacOS/KeepAwake" "$@"
    SH
    chmod 0755, bin/"keep-awake"
  end

  def caveats
    <<~EOS
      Once it is started, look for the eye icon in the menu bar.

      After `brew upgrade`, restart it to run the new version:
        brew services restart dewierwan/tap/keep-awake
    EOS
  end

  service do
    run opt_prefix/"Keep Awake.app/Contents/MacOS/KeepAwake"
    # Restart after a crash, but not after Quit.
    keep_alive successful_exit: false
    process_type :interactive
    # Tells the app that Homebrew, not the app, starts it at login.
    environment_variables KEEP_AWAKE_LOGIN_MANAGED_BY: "Homebrew"
  end

  test do
    assert_match "Session running", shell_output("#{bin}/keep-awake --status")
  end
end
