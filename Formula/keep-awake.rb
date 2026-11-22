class KeepAwake < Formula
  desc "Menu bar app that keeps a MacBook awake for a set time, lid open or closed"
  homepage "https://github.com/dewierwan/keep-awake"
  url "https://github.com/dewierwan/keep-awake/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "d7a26371250037cd5b2f85eaff321102496e7748a5188170a8b09702eaa4f4e3"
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
      Start Keep Awake now, and at every login:
        brew services start keep-awake

      Then look for the eye icon in the menu bar.

      After `brew upgrade keep-awake`, restart it:
        brew services restart keep-awake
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
