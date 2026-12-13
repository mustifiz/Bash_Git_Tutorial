#!/usr/bin/env bash
# Collects the puzzle solution character by character from the exercise files.
# Usage: from the bash_tutorial directory  ->  bash result.sh

cd "$(dirname "$0")" || exit 1

# 1-2: last letter of the file names (rev = reverse, cut -c1 = take first char)
c1=$(ls exercise_1/directoryB/solution_1.1 | grep first | rev | cut -c1)
c2=$(ls -a exercise_1/directoryB/solution_1.1 | grep second | rev | cut -c1)

# 3: run the program, take the letter between the quotes
c3=$(bash exercise_1/directoryB/program.sh | cut -d"'" -f2)

# 4: file size (bytes) -> ASCII character
size=$(wc -c < exercise_1/directoryC/text_file.txt | tr -d ' ')
c4=$(printf "\\$(printf '%03o' "$size")")

# 5: the letter between the quotes in the text file
c5=$(grep fifth exercise_2/solution_2.1.txt | cut -d"'" -f2)

# 6: nano's ^O WriteOut shortcut
c6=O

# 7-8: stack the two file names, take the letters under the '+' signs
template=$(ls exercise_3/part2 | sed 's/\.txt$//')
letters=$(ls exercise_3/part1 | sed 's/\.txt$//')
c78=$(awk -v t="$template" -v l="$letters" 'BEGIN{for(i=1;i<=length(t);i++) if(substr(t,i,1)=="+") printf substr(l,i,1)}')

# 9-10: letters in the file names left after deleting the files with a Y
c910=$(ls exercise_3/data | grep -v Y | tr -d 'X_\n')

# 11: output of the Python script
c11=$(python3 exercise_4/file.py | cut -d'"' -f2)

# 12-13: deduced from the rest of the word (PATAGO)
c1213=PA

# 14-15: file from the archive (exercise 5 must be unpacked first)
c1415=$(grep character exercise_5/solution/solution.txt | cut -d"'" -f2 | tr -d '\n')

# 16-17: lines of permissions.sh output that do not say 'character'
c1617=$(bash exercise_6/permissions.sh | grep -v character | tr -d '\n')

solution="$c1$c2$c3$c4$c5$c6$c78$c910$c11$c1213$c1415$c1617"

echo
echo "Characters:"
echo "$solution" | sed 's/./& /g'
echo
echo "Solution (${#solution} characters): $solution"
echo "🐧 Aptenodytes patagonicus = King penguin"
echo
