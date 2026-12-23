// Package greet is the smallest possible thing a test can be wrong about.
//
// glyph-livefire is where the fleet's CI machinery gets fired with live ammunition
// instead of being reasoned about. The go-bite gate needs a Go package whose
// behaviour can be broken and fixed on demand; this is it. Nothing ships from
// here.
package greet

import "strings"

// Greet addresses someone by name, ignoring whatever whitespace the caller
// happened to pass.
func Greet(name string) string {
	return "hi " + strings.TrimSpace(name)
}

// Shout greets in capitals. It is the shipping change this pull request makes;
// the test beside it deliberately pins something else.
func Shout(name string) string {
	return strings.ToUpper(Greet(name))
}

// Title greets with the name capitalised.
func Title(name string) string {
	return "hi " + strings.ToUpper(name[:1]) + name[1:]
}

// Farewell takes leave of someone by name, ignoring surrounding whitespace as
// Greet does.
func Farewell(name string) string {
	return "bye " + strings.TrimSpace(name)
}

// Whisper returns the greeting in lower case, so the release drill has a
// release-worthy change to classify.
func Whisper(name string) string {
	return strings.ToLower(Greet(name))
}
