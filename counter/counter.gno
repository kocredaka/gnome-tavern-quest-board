// Package counter is the Gno quickstart tutorial realm: a simple
// on-chain counter. Built 28 Nov 2026 as toolchain proof for the
// Gnome Tavern Hackathon (The Gnome Tavern Quest Board).
package counter

import "strconv"

var count int

func init() {
	count = 0
}

// Increment increases the counter by one.
func Increment() {
	count++
}

// GetCount returns the current counter value.
func GetCount() int {
	return count
}

// Render renders the realm as Markdown for gnoweb.
func Render(path string) string {
	return "## Counter\n\nCount: " + strconv.Itoa(count) + "\n"
}
