echo > dxtoolkit_list.md

for i in /home/pioro/oss_delphix/dxtoolkit/bin/dx_*.pl ; do 
	script=`basename $i .pl` 
	echo \* [${script}]\(https://github.com/delphix/dxtoolkit/wiki/${script}\) >> dxtoolkit_list.md 
        pod2markdown $i > ${script}.md 
done

