// Forms that are not version gates, or that are gates above the floor.
@available(*, unavailable)
func neverCallable() {}

@available(*, deprecated, message: "needs macOS 14 or newer")
func oldName() {}

@available(macOS, deprecated: 13, renamed: "newName")
func renamedLongAgo() {}

@available(macOS, introduced: 15)
func aboveFloorLongForm() {}

/* a gate inside a block comment is not code: if #available(macOS 13, *) {} */
func commented() {}
