#!/bin/bash
dir="$1"
malicious_dir="$2"
while true; do
shopt -s nullglob
files=("$malicious_dir"/*)
if [ ${#files[@]} -eq 0 ]; then
    echo "No files to review"
    exit 0
fi
for i in "${!files[@]}";
 do
 echo "$((i+1)). ${files[i]}"
done
 read -p "choose a file number : " choice
 if [[ ! "$choice" =~ ^[0-9]+$ ]]; then
    echo "Invalid input. Please enter a number."
    continue
fi
if [[ "$choice" -lt 1 ]] || [[ "$choice" -gt ${#files[@]} ]]; then
    echo "Invalid choice. Please select a valid file number."
    continue
fi
 index=$((choice-1))
 selected_file="${files[index]}"
 read -p "choose an action (1=Restore, 2=Delete, 3=Cancel): " action
 case "$action" in
    1)
      if cp "$selected_file" "$dir/";then
      file_hash=$(sha256sum "$selected_file" | cut -d ' ' -f1)
         if rm "$selected_file" ; then
            echo "${selected_file##*/} $file_hash">> whitelist.txt
            echo "restored $selected_file to $dir."
        else echo "Failed to delete $selected_file from $malicious_dir"
            fi
      else
         echo "Failed to restore file to $dir"
        fi
       ;;
    2)
       if rm "$selected_file" ; then
          echo "$selected_file permenantly deleted."
         else
            echo "Failed to delete $selected_file."
        fi
         ;;
    3)
         echo "Action canceled."
         ;;
    *)
       echo "Invalid action. Please select a valid option."
       ;;
esac
done

