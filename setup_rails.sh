#!/bin/bash

echo "Type in the name of the project:"
read name

cd $name
cd .devcontainer

docker compose up -d
docker exec -it $name-rails-app-1 bin/bash

