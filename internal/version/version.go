package version

import (
	"fmt"
	"runtime"
	"runtime/debug"
)

var Version string = "dev"

// Returns the name, version and commit with runtime version hash string (e.g., "tracewell 0.1.0 (commit: abc1234, go1.19.0)").
func String() string {
	return fmt.Sprintf("tracewell %s (commit: %s, %s)", Version, commit(), runtime.Version())
}

func commit() string {
	info, ok := debug.ReadBuildInfo()
	if !ok {
		return "none"
	}

	var revision string
	var modified bool

	for _, setting := range info.Settings {
		switch setting.Key {
		case "vcs.revision":
			revision = setting.Value[:7]
		case "vcs.modified":
			modified = setting.Value == "true"
		}
	}

	if revision == "" {
		return "none"
	}
	if modified {
		return revision + "-dirty"
	}

	return revision
}
