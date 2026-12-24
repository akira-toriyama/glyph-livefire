// Package canary is the package that a throwaway pull request adds, so that
// go-bite meets a test whose import does not exist before the pull request.
package canary

import "strings"

// Loud returns s in capitals.
func Loud(s string) string {
	return strings.ToUpper(s)
}
