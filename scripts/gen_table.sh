#!/bin/bash

NUM_NODES=${1:-100} # Enter Node Amount (Program Size). Will search 1..NUM_NODES. 
STATE_DEPTH=${2:-100} # Enter State Depth
NUM_PROGRAMS=${3:-100} # Enter Number of programs to sample
MINIMUM_NODE_COUNT=${4:-2} # Minimum node count. 
FILENAME=${5:-all.zpaq}

if [ -z "$TMPDIR" ]; then
	echo "Set TMPDIR.... Exiting."
	exit
fi

rm $TMPDIR/${FILENAME}program $TMPDIR/${FILENAME}result*

# Outer-outer loop - Size of program: 1..PROGRAM_SIZE (NUM_NODES)
for n in $(seq $MINIMUM_NODE_COUNT $NUM_NODES); do


#outer loop -- how many random programs to sample
for i in $(seq 1 $NUM_PROGRAMS); do

echo "Beginning sample $i for Node Count $n"

bash scripts/gen_random_graph.sh $n > "$TMPDIR/${FILENAME}program"

 
# Inner loop -- how deep into the states to sample
for f in $(seq 1 $STATE_DEPTH); do
	# Store full state
	./dcg "$TMPDIR/${FILENAME}program" $f  | grep node > "$TMPDIR/${FILENAME}result$f"
done
# State 0 is stored in the program file
zpaq add "$TMPDIR/$FILENAME" "$TMPDIR/${FILENAME}program" $TMPDIR/${FILENAME}result* -m2 -force &>/dev/null

rm $TMPDIR/${FILENAME}program $TMPDIR/${FILENAME}result*

done
done
