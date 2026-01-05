# igmsandbox
piblic repo for showing things around

# Find Text in Files Script

This is an AWK script that searches for files in a given directory containing a specific text pattern.

## Usage

```bash
awk -f find_text_in_files.awk -v search_text="text_to_find" -v dir_path="directory_path" /dev/null
```

## Parameters

- `search_text`: The text pattern to search for in files
- `dir_path`: The directory path to search in

## Example

```bash
# Find all files in /workspace/test_dir containing the text "important"
awk -f find_text_in_files.awk -v search_text="important" -v dir_path="/workspace/test_dir" /dev/null
```

## Notes

- The search is case-sensitive
- Only regular files are searched (directories are skipped)
- Files that do not contain the specified text are ignored
- The script uses `find` and `grep` internally for efficient searching