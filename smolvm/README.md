# smolvm

## run once
smolvm machine run --net --image debian -- uname -a
smolvm machine run --net -it \
  --image ubuntu \
  -v ./my-project:/workspace \
  -p 8080:8080 \
  -- /bin/bash

## persistent shell
smolvm machine create --name agy --net --image debian  -v .:/workspace -p 8080:8080
smolvm machine start --name agy
smolvm machine exec --name agy -- /bin/bash
smolvm machine shell --name agy
smolvm machine stop --name agy

## config file
smolvm machine create --name dev -s Smolfile
smolvm machine start --name dev
smolvm machine ssh dev
