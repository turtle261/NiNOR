#!/bin/bash

# Figure out the base algorithmic prior for the machine by iterating random programs up to NUM_NODE

NUM_NODE=${1:-50}


HEX_IDS=$(printf '%04x\n' $(shuf -i 0-65535 -n "$NUM_NODE"))

for f in $HEX_IDS; do
	echo "node $f $(shuf -i 0-1 -n 1 --random-source=/dev/urandom)"
done

hexids=($HEX_IDS)


for f in $HEX_IDS; do
	idx1=$(shuf -i 0-$(echo $NUM_NODE - 1 | bc) -n 1 --random-source=/dev/urandom)
	idx2=$(shuf -i 0-$(echo $NUM_NODE - 1 | bc) -n 1 --random-source=/dev/urandom)
	echo "${hexids[idx1]}->$f"
	echo "${hexids[idx2]}->$f"
done


