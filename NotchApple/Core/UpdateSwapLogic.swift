import Foundation

/// The shell script that replaces the installed app after the app has quit. It is kept apart so a test can run it on a
/// scratch folder. The old app is moved aside first, and put back if the new one can't be moved in.
enum UpdateSwapLogic {
    /// Arguments: 1 installed app, 2 new app, 3 where the old app is parked, 4 pid to wait for, 5 command that opens an app,
    /// 6 osascript (a test passes /usr/bin/true), used to show a message.
    static let script = """
    osa="$6"
    say() { "$osa" -e "display notification \\"$1\\" with title \\"Notch Apple\\"" 2>/dev/null; }
    while kill -0 "$4" 2>/dev/null; do sleep 0.2; done
    parked=0
    if [ -e "$1" ]; then
      # If the old app can't be moved aside, stop here: moving the new one now would put it inside the old bundle.
      if ! mv "$1" "$3"; then
        say "The update could not replace Notch Apple. Your current version was kept."
        "$5" "$1"
        exit 1
      fi
      parked=1
    fi
    if mv "$2" "$1"; then
      xattr -dr com.apple.quarantine "$1" 2>/dev/null
      "$5" "$1"
    else
      # The new app could not be put in place: bring the old one back so there is always an app to open.
      [ "$parked" = 1 ] && mv "$3" "$1"
      say "The update could not be installed. Your previous version was restored."
      "$5" "$1"
      exit 1
    fi
    """

    static func arguments(target: String, staged: String, backup: String, pid: Int32) -> [String] {
        ["-c", script, "sh", target, staged, backup, String(pid), "/usr/bin/open", "/usr/bin/osascript"]
    }
}
