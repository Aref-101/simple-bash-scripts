create_files() {
    echo -e "please enter a number to make n amount of files: \c"
    read num
    for (( i=1 ; i<=$num ; i++ ))
    do
	 filename=$(printf "%03d" "$i")	
       	 touch "/files/$filename"
    done
    ls -lah /files
    echo "$num files made succesfully!"
}
usr=`whoami`
if [ "$usr" == "root" ]
then
	if [ -d "/files" ]
	then
    		echo "/files directory already exists"
   		 create_files
	else
    		echo "/files directory does not exist"
   		 echo -e "make directory /files y or n ? \c"
   		 read ans

    		if [[ "$ans" == "y" || "$ans" == "Y" ]]
    		then
        		mkdir /files
        		echo "directory made!"
			create_files
   		 elif [[ "$ans" == "n" || "$ans" == "N" ]]
   		 then
        		echo "script aborted"
    		else
        		echo "invalid input"
    		fi
	fi
else
	echo "please run as root"
fi	
