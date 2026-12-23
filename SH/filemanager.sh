#!/bin/bash

SOURCE="."

echo "File Management Started"

for file in "$SOURCE"/*; do
    if [ -f "$file" ]; then
        extension="${file##*.}"

        if [ "$extension" = "$file" ]; then
            folder="Others"
        else
            folder="${extension^^}"
        fi

        mkdir -p "$folder"
        mv -- "$file" "$folder/"

        echo "Moved $file to $folder"
    fi
done

echo "File Management Completed!"
