// D2: a /* inside a line comment used to hide the rest of the file.
// see the /* marker in the docs

func d2LineComment() {
    if #available(macOS 13, *) {
        print("always true at floor 14")
    }
}
