#!/bash/bin


for fa in $(seq 3846 3857);do  fastp -i SRR3766${fa}_1.fastq SRR3766${fa}_2.fastq -o trim_result/SRR3766${fa}_trimmed_R1.fastq trim_result/SRR3766${fa}_trimmed_R2.fastq --detect_adapter_for_pe --trim_poly_g --trim_poly_x --trim_front1 15 --trim_front2 15 -h trim_result/SRR3766${fa}_fastp.html -w 16; done
