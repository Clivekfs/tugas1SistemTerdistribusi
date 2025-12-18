#!/bin/bash

python3 ../program/peer_node.py \
	--name A --listen 192.168.122.253 5001 \
	--peers B@192.168.122.65:5002 C@192.168.122.149:5003 D@192.168.122.159:5004 \
	--logger 192.168.122.149 5000 \
  	--offset-ms 600 \
	--initiate-broadcast --msg "Hello from A"