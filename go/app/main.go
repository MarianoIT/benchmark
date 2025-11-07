package main

import (
	"fmt"
	"io/ioutil"
	"log"
	"net/http"
)

func helloWorld(w http.ResponseWriter, r *http.Request) {
	fmt.Fprintf(w, "Hello World!")
}

func handleRequests() {
	http.HandleFunc("/", helloWorld)
	// Disable default logging by setting output to discard
	log.SetOutput(ioutil.Discard)
	log.Fatal(http.ListenAndServe(":5503", nil))
}

func main() {
	handleRequests()
}
