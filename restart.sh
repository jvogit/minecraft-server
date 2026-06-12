#!/bin/bash
screen -S minecraft -X stuff 'title @a title "Server will restart"^M'
for i in {60..0..-1}
do
    a="title @a actionbar \"Server restarting in $i seconds\"^M"
    screen -S minecraft -X stuff "$a"
    sleep 1
done
screen -S minecraft -X stuff 'kick @a Server is restarting^Mstop^M'

