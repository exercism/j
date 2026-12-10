#!/usr/bin/env bash

# Synopsis:
# Test the track's exercises.

# Example:
# ./bin/verify-exercises.sh

exit_code=0

# Verify the Practice Exercises
for practice_exercise_dir in ./exercises/practice/*/; do
    # Skip leftover folders of exercises that only exist in other branches
    if [ -f "${practice_exercise_dir}test.ijs" ]; then
        bin/verify-exercise.sh $(basename "${practice_exercise_dir}")
        if [ $? -ne 0 ]; then 
            echo "Error in ${practice_exercise_dir}"
            ((exit_code++))
        fi
    fi
done

exit $exit_code
