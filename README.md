# Assignnment 2: Handshake and simple API
Student: Nataliia Vytska  

Group: CS420 Gruop 2

Option: A1B7

---

**How to use script?**

The best approach is:

0. Clone repo: ```git clone https://github.com/nvytska/handshake_simple_api.git```
1. Create new clean VM: ```multipass launch --name handshake-api```.
2. Mount: ```multipass mount ./handshake_simple_api handshake-api:/home/ubuntu/handshake_simple_api```.
3. ```multipass shell handshake-api```
4. Go to directory: ```cd handshake-api```.
5. ```chmod +x apiServer.sh apiClient.sh configureServer.sh```
6. ```./configureServer.sh```
In second terminal:
7. ```multipass shell handshake-api```
8. ```./apiClient.sh 127.0.0.1 4242```
9. Check logs: ```sudo tail -n 10 /var/log/apiServer.log```
It should work.

**What the script does**

```apiServer.sh```:
Provides handshake, commands, logs all received and sent to ```/var/log/apiServer.log```.

```apiClient.sh```:
Completes the handshake and allows user to use commands in shell. 

```apiService.service```:
Runs ```/usr/bin/apiServer.sh```, make it run in 4242 port, restarts on any failure.

```configureServer.sh```:
Install socat, copy each file to right path, installs sevice file, reload and start system.
