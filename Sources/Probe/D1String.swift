// D1: a /* inside a string used to open a block comment that never closed.
let glob = "Sources/**/*.swift"

func d1String() {
    if #available(macOS 13, *) {
        print("always true at floor 14")
    }
}
