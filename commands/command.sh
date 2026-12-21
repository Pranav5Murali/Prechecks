docker images  #Busy box images ID is c6348fa86ba0
docker run -dit c6348fa86ba0   #Conatiner ID is bbebc6570635
docker exec -it bbebc6570635 sh

 uname -a
 ip addr


docker images  #github-runner-ssh runner ID is db1af0ae6a66
docker run -dit db1af0ae6a66 #Container ID is 6e829a88652f
docker exec -it 6e829a88652f /bin/bash

#Starting the runner

sudo chown -R ghrunner:ghrunner /actions-runner
sudo useradd -m -s /bin/bash ghrunner
sudo chown -R ghrunner:ghrunner /actions-runner
su - ghrunner
./config.sh --url https://github.com/Pranav5Murali/Prechecks --token <YOUR_TOKEN>
bash run.sh
./config.sh remove --token <your_token>

#Creating a bridge network

docker network create -d bridge busybox
docker network ls

#Running the docker containers on the bridge network

docker run -dit --name git-runner --network 88343c244e00 db1af0ae6a66
docker run -dit --name busybox-container --network 88343c244e00 c6348fa86ba0