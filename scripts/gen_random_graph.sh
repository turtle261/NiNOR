#!/bin/bash

# Figure out the base algorithmic prior for the machine by iterating random programs up to NUM_NODE

NUM_NODE=100

NUM_NODES=$(seq $NUM_NODE)



HEX_IDS=$(for f in $NUM_NODES; do openssl rand -hex 2 ; done)
HEX_IDS=$(echo $HEX_IDS | sort -u);

LOOPNUM=$(echo  $HEX_IDS | wc -w)
while [  $LOOPNUM != $NUM_NODE ]; do
	HEX_IDS=$(for f in $NUM_NODES; do openssl rand -hex 2 ; done);
	HEX_IDS=$(echo "$HEX_IDS" | sort -u);
done

for f in $HEX_IDS; do
	echo "node $f $(shuf -i 0-1 -n 1 --random-source=/dev/urandom)"
done

read -ra hexids <<< "$HEX_IDS"

for f in $HEX_IDS; do
	idx1=$(shuf -i 0-$(echo $NUM_NODE - 1 | bc) -n 1 --random-source=/dev/urandom)
	idx2=$(shuf -i 0-$(echo $NUM_NODE - 1 | bc) -n 1 --random-source=/dev/urandom)
	echo "${hexids[idx1]}->$f"
	echo "${hexids[idx2]}->$f"
done


#echo "$HEX_IDS"
