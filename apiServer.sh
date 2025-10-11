#!/bin/bash
set -euo pipefail 

LOGS="/var/log/apiServer.log"
DB="./db.txt"

send_and_log(){
	echo "$1"
	echo "SEND: $1" >> "$LOGS"
}

receive_and_log(){
	local msg
    read -r msg
    echo "RECEIVE: $msg" >> "$LOGS"
    echo "$msg"
}

handshake(){
	local msg

	msg=$(receive_and_log)
	if [[ "$msg" != "Hello!" ]]; then
		echo "Failed! Expected: Hello"
		exit 1
	fi 
	
	send_and_log "Hello! Your IP"

	msg=$(receive_and_log)
	if ! [[ "$msg" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
		echo "Failed! Expected: IPv4 address."
		exit 1
	fi

	send_and_log "Your name?"

	msg=$(receive_and_log)
	if [[ -z "$msg" ]]; then 
		echo "Failed! Expected non-empty name"
		exit 1
	fi 

	send_and_log "Ready"
}

GetMountsHigherThan(){
	local results
	results=$(awk -F';' -v h="$1" '$3 > h {print  $1 ";" $2 ";" $3}' "$DB")

	if [[ -z "$results" ]]; then
	 	echo "0"
    	echo "No data"
	else
		local count
		count=$(echo "$results" | wc -l)
		echo "$count"
		echo "$results"
	fi
}
GetMountInfo(){
	local result
	result=$(grep -i "^$1;" "$DB")
	if [[ -z "$result" ]]; then
		echo "0"
		echo "No data"
  	else
		echo "1"
		echo "$result"
  	fi
}

main(){
	 handshake

    while true; do
        local cmd
        cmd=$(receive_and_log)

        case "$cmd" in
            "exit")
                send_and_log "You shall not pass!"
                break
                ;;
            GetMountsHigherThan*)
                local h
                h=$(echo "$cmd" | awk '{print $2}')
                GetMountsHigherThan "$h"
                ;;
            GetMountInfo*)
                local name
                name=$(echo "$cmd" | awk '{print $2}')
                GetMountInfo "$name"
                ;;
            *)
                send_and_log "Unknown command"
                ;;
        esac
    done
}
main