
#!/bin/bash

# File management automation script

# Variable declaration
SOURCE="."

echo "File Management Script Started"

# Loop through all files
for file in "$SOURCE"/*; do

    # Check whether it is a regular file
    if [ -f "$file" ]; then

        # Extract file extension
        extension="${file##*.}"

        # Check file extension
        if [ "$extension" = "$file" ]; then
            folder="Others"
        else
            folder="${extension^^}"
        fi

        # Create folder if it does not exist
        if [ ! -d "$folder" ]; then
            mkdir -p "$folder"
        fi

        # Move file into its folder
        mv -- "$file" "$folder/"

        echo "Moved $file to $folder"

    fi

done
echo "File management completed!"
