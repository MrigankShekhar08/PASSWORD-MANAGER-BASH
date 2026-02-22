#!/bin/bash

FILE_PATH="$HOME/.vault.txt"

while true; do

clear


    echo "  _____ _    _ ______ _____  _      ____   _____ _  __"
    echo " / ____| |  | |  ____|  __ \| |    / __ \ / ____| |/ /"
    echo "| (___ | |__| | |__  | |__) | |   | |  | | |    | ' / "
    echo " \___ \|  __  |  __| |  _  /| |   | |  | | |    |  <  "
    echo " ____) | |  | | |____| | \ \| |___| |__| | |____| . \ "
    echo "|_____/|_|  |_|______|_|  \_\______\____/ \_____|_|\_\\"
    echo "                                        PRO VERSION   "
    echo "------------------------------------------------------"
    echo ""


echo "ENTER 1 TO VIEW THE PASSWORDS THAT ARE STORED"
echo "ENTER 2 TO SAVE NEW PASSWORDS"
echo "ENTER 3 TO SEARCH FOR A SAVED SERVICE"
echo "ENTER 4 TO DELETE A SAVED SERVICE"
echo "ENTER 5 TO EXIT"

read choice

if [ "$choice" == "1" ]; then
    # while  IFS=":" read -r service username password; do
    # dec_pass=$(echo "&password" | base64 -d)
    # echo "$service : $username : $dec_pass"
    # done < 
  cat "$FILE_PATH"
 read -p "PRESS ENTER TO GO BACK TO MENU"

elif [ "$choice" == "2" ]; then
 echo "ENTER THE SERVICE NAME"
 read ser_n
 echo "ENTER THE USERNAME"
 read us_n
 echo "ENTER THE PASSWORD"
 read -s pss_n
 enc_pass=$( echo -n "$pss_n" | base64 )
 echo "YOUR DETAILS WILL BE SAVED"
 echo "$ser_n : $us_n : $enc_pass" >> "$FILE_PATH"
 read -p "PRESS ENTER TO GO BACK TO MENU"

elif [ "$choice" == "3" ]; then
 echo "ENTER THE NAME OF THE SERVICE YOU WANT TO SEARCH FOR"
 read ser
 grep -i $ser "$FILE_PATH"
 status=$?
 if [ $status -eq 1 ]; then
  echo "SERVICE NOT FOUND"
 elif [ $status -eq 2 ]; then
  echo "SOME ERROR OCCURED"
 fi
 read -p "PRESS ENTER TO GO BACK TO MENU"

elif [ "$choice" == "4" ]; then
 echo "ENTER THE NAME OF THE SERVICE YOU WANT TO REMOVE"
 read serd
 if grep -iq "$serd" "$FILE_PATH" ; then
 sed -i "/$serd/Id" "$FILE_PATH"
 echo "THE SERVICE HAS BEEN REMOVED"
 else
 echo "SERVICE NOT FOUND,NOTHING WAS REMOVED"
 fi
 read -p "PRESS ENTER TO GO BACK TO MENU"

elif [ "$choice" == "5" ]; then
 echo "THANKS FOR USING SHERLOCK"
 break

else
 echo "WRONG INPUT"
 read -p "PRESS ENTER TO GO BACK TO Menu"
fi

done
