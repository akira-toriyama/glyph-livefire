package greet

import (
	"fmt"
	"testing"
)

// TestCanaryVacuousWithAGoLog pins nothing: it passes on the source before this
// pull request. It prints the line that go writes for a package that does not
// compile.
func TestCanaryVacuousWithAGoLog(t *testing.T) {
	fmt.Println("FAIL\tgithub.com/akira-toriyama/glyph-livefire/greet [build failed]")
	if got := Greet("ada"); got != "hi ada" {
		t.Fatalf("Greet(\"ada\") = %q, want %q", got, "hi ada")
	}
}
