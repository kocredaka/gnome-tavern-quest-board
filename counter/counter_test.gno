package counter

import "testing"

func TestIncrement(t *testing.T) {
	before := GetCount()
	Increment()
	if GetCount() != before+1 {
		t.Fatalf("expected count %d, got %d", before+1, GetCount())
	}
}
