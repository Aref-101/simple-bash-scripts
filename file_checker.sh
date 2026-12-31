
while true
do
    echo -e "Please enter a FILE PATH to check if it exists or not\nWrite ok to exit"
    read -r path
    #when comparing to ok the input becomes lowercase	
    if [[ "${path,,}" == "ok" ]]
    then
        echo "Script exited successfully!"
        break

    elif [[ -f "$path" ]]
    then
        echo "$path exists!"

    # Check if the entered path is a directory
    elif [[ -d "$path" ]]
    then
        echo "Please enter a valid FILE PATH, not a directory!"

    else
        echo "$path does not exist!"
    fi
done

