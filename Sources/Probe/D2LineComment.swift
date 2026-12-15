// A /* inside a line comment, then gates above the floor.
// see the /* marker in the docs

func aboveFloorAfterComment() {
    if #unavailable(macOS 15) {
        print("fallback for 14")
    }
    if #available(
        macOS 15,
        *
    ) {
        print("wrapped, above the floor")
    }
}
