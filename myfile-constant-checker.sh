echo -e "waiting for file..."
while [ ! -f "/myfile" ]
do
	sleep 1
done
echo "/myfile created"
