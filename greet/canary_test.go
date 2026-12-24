package greet

import "testing"

// TestCanaryNeedsTheChange calls a function that only this pull request has, so
// it does not build on the source before it.
func TestCanaryNeedsTheChange(t *testing.T) {
	if got := Canary("ada"); got != "canary ada" {
		t.Fatalf("Canary(\"ada\") = %q, want %q", got, "canary ada")
	}
}
