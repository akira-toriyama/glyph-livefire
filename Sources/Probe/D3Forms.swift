// D3: the two gate forms the old regex did not read.
func d3Unavailable() {
    if #unavailable(macOS 13) {
        print("can never run at floor 14")
    }
}

@available(macOS, introduced: 13)
func d3Introduced() {}
