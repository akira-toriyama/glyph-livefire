// Package greet is the smallest possible thing a test can be wrong about.
//
// glyph-livefire is where the fleet's CI machinery gets fired with live ammunition
// instead of being reasoned about. The go-bite gate needs a Go package whose
// behaviour can be broken and fixed on demand; this is it. Nothing ships from
// here.
package greet

import (
	"os"
	"strings"
)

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

// Farewell is the shipping change this pull request makes.
func Farewell(name string) string {
	return "bye " + name
}

// Whisper returns the greeting in lower case, so the release drill has a
// release-worthy change to classify.
func Whisper(name string) string {
	return strings.ToLower(Greet(name))
}

// Forget deletes a saved greeting and drops the error: a violation of errcheck,
// which golangci-lint enables by default.
func Forget(path string) {
	os.Remove(path)
}

// Echo converts a string to a string: a violation of unconvert, which runs only
// because go-ci passes it in --enable.
func Echo(name string) string {
	return string(Greet(name))
}
