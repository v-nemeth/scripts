#!/bin/bash

echo "Type in the name of the project:"
read name

rails new --devcontainer --database=postgresql --css=tailwind $name
cd $name

git remote add foundation git@github.com:v-nemeth/foundation.git
git fetch foundation

git add .
rm app/assets/views/layouts/application.html.erb
git commit -m "initial commit"
git cherry-pick 8ea1dfaef5aae3e2090e093f26872dd4355fa429

