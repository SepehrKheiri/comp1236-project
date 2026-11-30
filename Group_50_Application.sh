
#!/bin/bash

# COMP1236 - Group Project
# Group 50

TASK=""

# --------------------------------
# TASK 1 - HEXAGONAL NUMBERS
# --------------------------------

hexagonal_numbers() {
    echo "Calculating hexagonal numbers"
}

# --------------------------------
# TASK 2 - SQUARE NUMBERS
# --------------------------------

square_numbers() {
    echo "Calculating square numbers"
}

# --------------------------------
# TASK 3 - QUADRATIC SEQUENCE
# --------------------------------

quadratic_sequence() {

    echo "================================"
    echo "       QUADRATIC SEQUENCE"
    echo "================================"

    # STEP 1: GET AND VALIDATE INPUT

    valid=0

    while [ $valid -eq 0 ]
    do
        read -p "Enter value of a: " a
        read -p "Enter value of b: " b
        read -p "Enter value of c: " c

        read -p "Enter starting position (n1): " n1
        read -p "Enter ending position (n2): " n2

        read -p "Enter positive integer x: " x

        invalid=0

        for value in "$a" "$b" "$c" "$n1" "$n2" "$x"
        do
            case "$value" in
                ""|*[!0-9]*)
                    invalid=1
                    ;;
            esac
        done

        if [ $invalid -eq 1 ]
        then
            echo "Error: All inputs must be non-negative integers."
            echo "Please try again."

        elif [ "$n1" -lt 1 ] || [ "$n2" -lt "$n1" ] || [ "$x" -lt 1 ]
        then
            echo "Error: n1 and x must be positive, and n2 must be greater than or equal to n1."
            echo "Please try again."

        else
            valid=1
            echo ""
            echo "All inputs are valid!"
        fi
    done

    # STEP 2: GENERATE QUADRATIC TERMS

    prime_count=0
    sum=0
    n=$n1

    echo ""
    echo "Quadratic Sequence:"
    echo "-------------------"

    while [ "$n" -le "$n2" ]
    do
        term=$((a * n * n + b * n + c))

        echo "Position $n: $term"

        # Check whether the term is prime

        if [ "$term" -lt 2 ]
        then
            echo "$term is not a prime number"
        else
            divisor=2
            is_prime=1

            while [ "$divisor" -lt "$term" ]
            do
                if [ $((term % divisor)) -eq 0 ]
                then
                    is_prime=0
                    break
                fi

                divisor=$((divisor + 1))
            done

            if [ "$is_prime" -eq 1 ]
            then
                echo "$term is a prime number"
                prime_count=$((prime_count + 1))
            else
                echo "$term is not a prime number"
            fi
        fi

        sum=$((sum + term))

        if [ "$n" -eq "$n1" ]
        then
            first_term=$term
        fi

        last_term=$term

        n=$((n + 1))
    done

    # STEP 3: DISPLAY RESULTS

    echo ""
    echo "Sum of all terms: $sum"
    echo "First term: $first_term"
    echo "Last term: $last_term"
    echo "Total prime numbers: $prime_count"

    # STEP 4: CALCULATE PRODUCT

    product=$((first_term * last_term))

    echo "Product of first and last terms: $product"

    # STEP 5: CHECK MULTIPLE OF X

    if [ $((product % x)) -eq 0 ]
    then
        echo "$product is a multiple of $x."
    else
        echo "$product is not a multiple of $x."
    fi
}

# --------------------------------
# DISPLAY TASK MENU
# --------------------------------

display_task_choices() {
    echo " "
    echo "Usage:"
    echo "  Task choices (Input a letter to choose a task)"
    echo "  H, h    - Calculate hexagonal numbers"
    echo "  S, s    - Calculate square numbers"
    echo "  Q, q    - Calculate quadratic sequences"
    echo " "
    echo "  exit    - Quit the application"
    echo " "
}

# --------------------------------
# VALIDATE TASK CHOICE
# --------------------------------

validate_task() {

    local TASK_CHOICES=("H" "h" "S" "s" "Q" "q")
    local task=$1

    for i in "${TASK_CHOICES[@]}"
    do
        if [ "$task" = "$i" ]
        then
            return 0
        fi
    done

    return 1
}

# --------------------------------
# GET TASK CHOICE
# --------------------------------

get_task_choice() {

    display_task_choices

    while true
    do
        read -p 'Task: ' task

        if [ "$task" = "exit" ]
        then
            return 1
        fi

        validate_task "$task"
        local is_valid=$?

        if [ $is_valid -eq 1 ]
        then
            echo ""
            echo "Invalid Choice"
            continue
        fi

        TASK="$task"
        return 0
    done
}

# --------------------------------
# PASSWORD VERIFICATION
# --------------------------------

verify() {

    local max_attempts=3
    local password="k99"
    local password_attempts=0

    while [ $password_attempts -lt $max_attempts ]
    do
        read -p 'Enter Password: ' pswd

        password_attempts=$((password_attempts + 1))

        if [ "$pswd" = "$password" ]
        then
            echo "Access granted!"
            return 0
        else
            echo "Incorrect password."

            if [ $password_attempts -eq 2 ]
            then
                echo "You have only one attempt left."
            elif [ $password_attempts -eq 3 ]
            then
                echo "You are out of attempts."
                return 1
            fi
        fi
    done
}

# --------------------------------
# MAIN APPLICATION
# --------------------------------

main() {

    verify

    local is_verified=$?

    if [ $is_verified -eq 1 ]
    then
        echo "User verification failed."
        exit 0
    fi

    while true
    do
        get_task_choice

        local choice_result=$?

        if [ $choice_result -eq 1 ]
        then
            echo "Thank you for using the application!"
            exit 0
        fi

        echo ""

        if [ "$TASK" = "H" ] || [ "$TASK" = "h" ]
        then
            hexagonal_numbers

        elif [ "$TASK" = "S" ] || [ "$TASK" = "s" ]
        then
            square_numbers

        elif [ "$TASK" = "Q" ] || [ "$TASK" = "q" ]
        then
            quadratic_sequence
        fi

        echo ""
        read -p "Would you like to perform another task? (Y/N): " answer

        case "$answer" in
            Y|y)
                continue
                ;;
            N|n)
                echo "Thank you for using the application!"
                exit 0
                ;;
            *)
                echo "Invalid response. Returning to the main menu."
                ;;
        esac
    done
}

# --------------------------------
# START APPLICATION
# --------------------------------

main
