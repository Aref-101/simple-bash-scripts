echo -e "Enter username:\c "
read  username
#grep "^string" the ^ means searching only the first of  the string which has the username.
getUname=$(grep "^${username}:" /etc/passwd)

if [[ -n "$getUname" ]]
then
    #-f6 or -f7 cuts the 6 or 7 field of the line.
    home=$(echo "$getUname" | cut -d: -f6)
    shell=$(echo "$getUname" | cut -d: -f7)

    echo "------------------------"
    echo "User found!"
    echo "Username: $username"
    echo "Home directory: $home"
    echo "Login shell: $shell"
    echo "------------------------"
else
    echo "User '$username' does not exist!"
fi
