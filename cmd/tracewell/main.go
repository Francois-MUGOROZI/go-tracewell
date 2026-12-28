package main

import (
	"fmt"
	"os"

	"github.com/francois-mugorozi/go-tracewell/internal/version"
)

func main() {
	args := os.Args[1:]
	if len(args) == 0 {
		fmt.Fprintln(os.Stderr, "usage: tracewell <command>")
		os.Exit(2)
	}

	switch args[0] {
	case "version":
		fmt.Println(version.String())
	default:
		fmt.Fprintf(os.Stderr, "unknown command: %q\n", args[0])
		os.Exit(2)
	}
}
