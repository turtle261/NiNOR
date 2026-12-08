#!/bin/bash

rm /tmp/program /tmp/result* 
#outer loop -- how many random programs to sample
for i in $(seq 1 100); do

echo "Beginning $i"

bash scripts/gen_random_graph.sh > /tmp/program

# Inner loop -- how deep into the states to sample
for f in $(seq 1 100); do
	./dcg /tmp/program $f  | head > /tmp/result$f
done

zpaq add /tmp/all.zpaq /tmp/program /tmp/result* -m2 

rm /tmp/program /tmp/result*

done
