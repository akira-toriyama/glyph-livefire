package greet

import "testing"

func TestTitleKeepsACapital(t *testing.T) {
	if got := Title("Ada"); got != "hi Ada" {
		t.Fatalf("Title(Ada) = %q, want %q", got, "hi Ada")
	}
}
