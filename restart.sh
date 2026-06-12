#!/bin/bash
tmux send-keys -t minecraft 'title @a title "Server will restart"' Enter
for i in {60..0..-1}
do
    a="title @a actionbar \"Server restarting in $i seconds\""
    tmux send-keys -t minecraft "$a" Enter
    sleep 1
done
tmux send-keys -t minecraft 'kick @a Server is restarting' Enter 'stop' Enter
