#!/bin/bash
set -euo pipefail

if [[ $# -lt 2 ]]; then
    echo "Usage: $0 <IP address> <port>"
    exit 1
fi

IP=$1
PORT=$2

handshake(){
    exec 3<>/dev/tcp/$IP/$PORT || { 
        echo "Connection failed"; 
        exit 1; 
    }
    echo "Hello!" >&3
    read -r msg <&3
    echo "$msg"

    if [[ "$msg" != "Hello! Your IP?" ]]; then 
        echo "Failed! Expected 'Hello! Your IP?'"
        echo "You shall not pass!"
        exit 1
    fi 

    echo "$IP" >&3
    read -r msg <&3
    echo "$msg"

    if [[ "$msg" != "Your name?" ]]; then 
        echo "Failed! Expected 'Your name?'"
        exit 1
    fi
    read -rp "Enter your name: " name
    echo "$name" >&3

    read -r msg <&3
    echo "$msg"

    if [[ "$msg" != "Ready." ]]; then 
        echo "Failed! Expected 'Ready.'"
        exit 1
    fi
    
    echo "Availiable commands: GetMountsHigherThan <height(m)>, GetMountInfo <mount_name>, exit" 
}

main(){

    while true; do
        read -rp ">" cmd
        echo "$cmd" >&3
        read -r response <&3
        if [[ "$response" == "You shall not pass!" ]]; then
            echo "$response"
            break
        fi
        if [[ "$response" =~ ^[0-9]+$ ]]; then
            echo "$response"
            count=$response
            if (( count == 0 )); then
                read -r line <&3
                echo "$line"
            else
                for ((i=0; i<count; i++)); do
                    read -r line <&3
                    echo "$line"
                done
            fi
        else
            echo "$response"
        fi
        
    done
}

handshake
main
exec 3<&-
exec 3>&-