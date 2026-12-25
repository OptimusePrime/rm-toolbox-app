package main

import (
	"fmt"

	appload "github.com/OptimusePrime/rm-appload-client-go"
)

var PingMessage appload.MessageType = 1

func main() {
	backend := appload.NewAppLoadBackend()

	backend.RegisterMessageHandler(PingMessage, func(contents string, replier appload.MessageSender) {
		fmt.Println(contents)
		replier.SendMessage(PingMessage, []byte("Hello from backend!"))
	})

	backend.Run()
}
