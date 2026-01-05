#!/usr/bin/awk -f

# This script finds files in a directory that contain a given text
# Usage: awk -f find_text_in_files.awk -v search_text="text_to_find" -v dir_path="directory_path" /dev/null

BEGIN {
    if (!search_text || !dir_path) {
        print "Usage: awk -f find_text_in_files.awk -v search_text=\"text_to_find\" -v dir_path=\"directory_path\" /dev/null" > "/dev/stderr"
        exit 1
    }

    # Build command to list all files in directory and search for the text in each
    cmd = "find \"" dir_path "\" -type f -exec grep -l \"" search_text "\" {} \\; 2>/dev/null"
    
    # Process each file that contains the search text
    while ((cmd | getline file) > 0) {
        print file
    }
    
    close(cmd)
}