echo > dxtoolkit_list.md

for i in /Users/mprzepiorowski/Documents/oss_dxtoolkit/dxtoolkit/bin/dx_*.pl ; do 
	script=`basename $i .pl` 
	echo \* [${script}]\(https://github.com/delphix/dxtoolkit/wiki/${script}\) >> dxtoolkit_list.md 
        pod2markdown $i > ${script}.md 
done

