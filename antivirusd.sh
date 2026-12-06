#!/bin/bash
dir="$1"
malicious_dir="$2"
interval="$3"
if [ -d "$dir" ]; then
    echo "Directory exists: $dir"
else
    echo "Directory does not exist"
    exit 1
fi
scan_files() {
for file in "$dir"/*
do
[[ -f "$file" ]] || continue
file_hash=$(sha256sum "$file" | cut -d ' ' -f1)
filename="${file##*/}"
if grep -Fxq "$filename $file_hash" whitelist.txt; then
    continue
    fi
   if [[ "$file" == *.exe || "$file" == *.bat|| "$file" == *.scr || "$file" == *.vbs || "$file" == *.ps1 ]]|| grep -Eiq 'virus|malware|trojan|worm|ransomware' "$file"; then
      echo "suspicious file found: $file"
      if cp "$file" "$malicious_dir/"; then
         rm "$file"
         echo ""$file" is malicious and it is DELETED"
      else
         echo "Failed to copy file to malicious directory: $malicious_dir"
         fi
      fi
    done
    }
    scan_files
    ls -l "$dir" > directory-info.last
    while true; do
        sleep "$interval"
        ls -l "$dir" > directory-info.new
        if  cmp -s directory-info.last directory-info.new; then
            echo "No changes"
        else
            echo "Changed or comparison failed"
            scan_files
            cp directory-info.new directory-info.last
            fi
        done

