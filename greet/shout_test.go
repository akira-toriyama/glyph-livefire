package greet

import "testing"

// TestShoutSaysSomething pins nothing on purpose: it passes without the change.
func TestShoutSaysSomething(t *testing.T) {
	if Shout("ada") == "" {
		t.Fatal("Shout(ada) is empty")
	}
}
