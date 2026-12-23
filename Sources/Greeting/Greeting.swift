public func greet(_ name: String) -> String {
    "hi " + name
}

public func shout(_ name: String) -> String {
    greet(name).uppercased() + "!"
}
