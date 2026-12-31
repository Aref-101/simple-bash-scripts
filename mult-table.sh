for (( i=1 ; i<=10 ; i++ ))
do
	echo -e "\n"
	for (( b=1 ; b<=10 ; b++ ))
	do
		let ans=i*b
		echo -e "$i*$b=$ans \c"
	done	
done

