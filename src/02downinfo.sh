#!/bin/bash
#用于下载sra的基本信息，主要为样本信息，还有名字

if [[ -f 'output.csv' ]];then
	true
else
	touch 'output.csv'
fi

for id in $(seq 466 477);
do
  esearch -db sra -query "SRX32542$id" | efetch -format docsum | xtract -pattern DocumentSummary -element Title '@acc' 'LIBRARY_NAME' >> 'output.csv'
done

if [ $? -ne 0 ];
then
	echo "命令1失败"
	exit 1
fi
