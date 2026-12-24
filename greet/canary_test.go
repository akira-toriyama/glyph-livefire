package greet

import (
	"testing"

	"github.com/akira-toriyama/glyph-livefire/canary"
)

func TestCanaryImportsAnAddedPackage(t *testing.T) {
	if got := canary.Loud(Greet("ada")); got != "HI ADA" {
		t.Fatalf("canary.Loud(Greet(\"ada\")) = %q, want %q", got, "HI ADA")
	}
}
