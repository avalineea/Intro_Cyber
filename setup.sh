#!/bin/bash

# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("atanaka" "alee" "rpatel")

sudo rm -rf /home/atanaka
sudo userdel atanaka
sudo useradd -m atanaka
sudo rm -rf /home/alee
sudo userdel alee
sudo useradd -m alee
sudo rm -rf /home/rpatel
sudo userdel rpatel
sudo useradd -m rpatel
# create the users by looping through the array
for username in "${usernames[@]}"
do
    sudo useradd -m "$username"
done

echo "Successfully created users"
sudo mkdir /home/atanaka/homework
sudo mkdir /home/alee/homework
sudo mkdir /home/rpatel/homework
sudo mkdir /home/atanaka/projects
sudo mkdir /home/alee/projects
sudo mkdir /home/rpatel/projects
echo successfully created directories
touch /home/atanaka/homework/homework1
# Created file "homework1" in homework directory for user atanaka
echo successfully created file "homework1"
echo 'My Answers' > /home/atanaka/homework/homework1
sudo ln /home/atanaka/homework/homework1 /home/alee/homework/homework1
# Creates a hard link from “homework1” into alee’s “homework” directory to “homework1” in atanaka’s “homework” directory.
sudo ln -s /home/atanaka/homework/homework1 /home/rpatel/homework/homework1
#Create a symbolic link from “homework1” in rpatel’s “homework” directory to “homework1” in atanaka’s “homework” directory.
cat /home/atanaka/homework/homework1
cat /home/alee/homework/homework1
cat /home/rpatel/homework/homework1
#extra credit
ls -la
tree
whoami
echo project finished