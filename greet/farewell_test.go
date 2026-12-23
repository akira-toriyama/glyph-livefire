package greet

import "testing"

func TestFarewellTrimsSurroundingWhitespace(t *testing.T) {
	if got := Farewell("  ada\t"); got != "bye ada" {
		t.Fatalf("Farewell(%q) = %q, want %q", "  ada\t", got, "bye ada")
	}
}
