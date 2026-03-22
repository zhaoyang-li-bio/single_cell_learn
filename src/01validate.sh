#!/bin/bash

for sra in $(ls -d */ | sed 's|/$||');
do 
   vdb-validate $sra 2>&1 | grep -E "(is consistent|is valid|error|fail)"
done
