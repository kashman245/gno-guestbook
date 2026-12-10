package guestbook

import "std"

var messages []string

func AddMessage(cur realm, msg string) {
    messages = append(messages, msg)
}

func Render(path string) string {
    result := "# My Guestbook\n\n"
    if len(messages) == 0 {
        result += "No messages yet. Be the first!\n"
    } else {
        for i, m := range messages {
            result += std.Itoa(i+1) + ". " + m + "\n"
        }
    }
    return result
}
