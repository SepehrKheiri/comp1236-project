
is_even() {
   local num=$1
   if [ $((num % 2)) -eq 0 ]; then
       return 0 # true
   else
       return 1 # false
   fi
}

is_hexagonal_number() {
    local num=$1

    local nth_hex=1

    # Calculates all the hexagonal numbers up to the number (num)
    # and checks if an hexagonal number is equal to number (num)
    while [ $((nth_hex*(2*nth_hex - 1))) -le $num ]; do
        if [ $((nth_hex*(2*nth_hex - 1))) -eq $num ]; then
            return 0 # true
        fi

        ((nth_hex++))
    done

    return 1 # false
}

hexagonal_numbers() {
    # Task 1: Hexagonal Numbers are those denumerating a collection of objects which can be arranged in the form of a regular hexagon.
    echo " "
    echo "Hexagonal Numbers"
    echo " "
    echo "Specify range"

    while true; do
    read -p 'Start: ' first
    read -p 'End: ' last

    if ! [[ "$first" =~ ^[0-9]+$ ]] || ! [[ "$last" =~ ^[0-9]+$ ]]; then
    echo "Invalid input. Please enter whole numbers."
else
    first=$((10#$first))
    last=$((10#$last))

    if [ "$first" -gt "$last" ]; then
        echo "The start range cannot be greater than the end range"
    else
        break
    fi
fi
done
echo " "

    local start=$first
    local count_odd=0
    local count_even=0
    local sum_odd=0
    local sum_even=0

while [ $start -le $last ]; do
        is_hexagonal_number $start
        local is_hex=$?

        if [ $is_hex -eq 0 ]; then
            is_even $start
            local even=$?

            if [ $even -eq 0 ]; then
                ((count_even+=1))
                ((sum_even+=start))
                echo "Even: $start"
            else
                ((count_odd+=1))
                ((sum_odd+=start))
                echo "Odd:  $start"
            fi
        fi

        ((start+=1))
    done

    echo " "
    echo "Total number of odd hexagonal numbers: $count_odd"
    echo "Total number of even hexagonal numbers: $count_even"
    echo "Sum of all odd hexagonal numbers: $sum_odd"
    echo "Sum of all even hexagonal numbers: $sum_even"
}

# Checks that an input is a positive whole number (1, 2, 3 ...)
# The test fails for letters, decimals and empty input, so those return false too
is_positive_integer() {
    if [[ "$1" =~ ^[0-9]+$ ]] && [ "$((10#$1))" -gt 0 ]; then
        return 0 # true
    else
        return 1 # false
    fi
}

# Keeps asking the user until a positive whole number is entered
NUMBER=0
read_positive_integer() {
    local prompt=$1

    while true; do
        read -p "$prompt" input

        is_positive_integer "$input"
        local is_valid=$?

        if [ $is_valid -eq 0 ]; then
            NUMBER=$((10#$input))
            return 0
        fi

        echo "Invalid input. Please enter a positive whole number."
    done
}

square_numbers() {
    # Task 2: Square numbers in odd positions, and sums of two consecutive square numbers
    echo " "
    echo "Square Numbers"
    echo " "

    read_positive_integer 'Enter starting position: '
    local start=$NUMBER
    read_positive_integer 'How many square numbers to print: '
    local how_many=$NUMBER
    read_positive_integer 'Enter positive integer x: '
    local x=$NUMBER
    read_positive_integer 'Enter maximum value for sums of consecutive squares: '
    local max=$NUMBER


    local position=$start

    # Only odd positions are printed, so an even start moves to the next position
    is_even $position
    local even=$?
    if [ $even -eq 0 ]; then
        ((position+=1))
        echo " "
        echo "Position $start is even, starting from position $position"
    fi

    echo " "
    echo "Square numbers in odd positions:"

    local printed=0
    local factor_count=0

    while [ $printed -lt $how_many ]; do
        local square=$((position * position))

        if [ $((x % square)) -eq 0 ]; then
            echo "Position $position: $square is a factor of $x"
            ((factor_count+=1))
        else
            echo "Position $position: $square is not a factor of $x"
        fi

        ((position+=2))
        ((printed+=1))
    done

    echo " "
    echo "Total square numbers that are factors of $x: $factor_count"

    # numbers that are the sum of two consecutive square numbers
    echo " "
    echo "Sums of two consecutive square numbers up to $max:"

    local n=1
    local sum_count=0
    local next=$((n + 1))
    local sum=$((n * n + next * next))

    while [ $sum -le $max ]; do
        echo "$sum = $((n * n)) + $((next * next))  (square number $n + square number $next)"
        ((sum_count+=1))

        ((n+=1))
        next=$((n + 1))
        sum=$((n * n + next * next))
    done

    echo " "
    echo "Total numbers found: $sum_count"
}

    is_nonnegative_integer() {
    if [[ "$1" =~ ^[0-9]+$ ]] && [ "$((10#$1))" -ge 0 ]; then
        return 0
    else
        return 1
    fi
}

read_nonnegative_integer() {
    local prompt=$1

    while true; do
        read -p "$prompt" input

        if is_nonnegative_integer "$input"; then
            NUMBER=$((10#$input))
            return 0
        fi

        echo "Invalid input. Please enter a non-negative whole number."
    done
}

quadratic_sequence() {

    echo " "
    echo "Quadratic Sequence"
    echo " "
    read_nonnegative_integer 'Enter a: '
    local a=$NUMBER

    read_nonnegative_integer 'Enter b: '
    local b=$NUMBER

    read_nonnegative_integer 'Enter c: '
    local c=$NUMBER

    read_positive_integer 'Enter starting position (n1): '
    local n1=$NUMBER

    while true; do
        read_positive_integer 'Enter ending position (n2): '
        local n2=$NUMBER

        if [ "$n2" -ge "$n1" ]; then
            break
        fi

        echo "Invalid input. Ending position must be greater than or equal to starting position."
    done

    read_positive_integer 'Enter positive integer x: '
    local x=$NUMBER


    local n=$n1
    local sum=0
    local prime_count=0
    local first=0
    local last=0

    echo " "
    echo "Sequence:"

    while [ $n -le $n2 ]; do
        local term=$((a*n*n + b*n + c))

        echo "Position $n: $term"

        if [ $n -eq $n1 ]; then
            first=$term
        fi

        last=$term
        sum=$((sum + term))

        if [ $term -lt 2 ]; then
            echo "$term is not prime"
        else
            local d=2
            local prime=1

            while [ $d -lt $term ]; do
                if [ $((term % d)) -eq 0 ]; then
                    prime=0
                    break
                fi

                d=$((d + 1))
            done

            if [ $prime -eq 1 ]; then
                echo "$term is prime"
                prime_count=$((prime_count + 1))
            else
                echo "$term is not prime"
            fi
        fi

        n=$((n + 1))
    done

    echo " "
    echo "Sum of all terms: $sum"
    echo "Number of prime terms: $prime_count"

    local product=$((first * last))

    echo "Product of first and last terms: $product"

    if [ $((product % x)) -eq 0 ]; then
        echo "$product is a multiple of $x"
    else
        echo "$product is not a multiple of $x"
    fi
}

display_task_choices() {
    echo " "
    echo "Usage: "
    echo "  Task choices (Input a letter to choose a task)"
    echo "  H, h    - Calculate hexagonal numbers"
    echo "  S, s    - Calculate square numbers"
    echo "  Q, q    - Calculate quadratic sequences"
    echo " "
    echo "  exit    - Quit the application"
    echo "  press CTRL + C to exit"
    echo " "
}

# Checks if the users task input is a valid task
validate_task() {
    local TASK_CHOICES=("H" "h" "S" "s" "Q" "q")
    local task=$1

    for i in "${TASK_CHOICES[@]}"; do
        if [ "$task" = "$i" ]; then
            return 0 # true
        fi
    done

    return 1 # false
}

TASK=""
get_task_choice() {
    display_task_choices

    while true; do
        read -p 'Task: ' task

        if [ "$task" = "exit" ] || [ "$task" = "EXIT" ] || [ "$task" = "Exit" ]; then
        echo "Exiting the application. Goodbye!"
        exit 0
        fi

        validate_task "$task"
        local is_valid=$?

        if [ $is_valid -eq 1 ]; then
            echo " "
            echo "Invalid Choice"
            display_task_choices
            continue
        fi

        TASK="$task"
        return 0
    done
}

verify() {
    local max_attempts=3
    local password="k99"
    local password_attempts=0

    while [ "$password_attempts" -lt "$max_attempts" ]; do
        read -p 'Enter Password: ' pswd
        ((password_attempts+=1))

        if [ "$pswd" = "$password" ]; then
            return 0 # true
        else
            if [ $password_attempts -eq 2 ]; then
                echo "You have only one attempt left"
                continue
            elif [ $password_attempts -eq 3 ]; then
                echo "You are out of attempts"
                return 1 # false
            fi
        fi
    done
}


main() {
    verify
    local is_verified=$?
    if [ $is_verified -eq 1 ]; then
        echo "User verification failed"
        exit 0
    fi

    while true; do
        get_task_choice

       if [ "$TASK" = "H" ] || [ "$TASK" = "h" ]; then
           echo "You selected: Hexagonal Numbers"
           hexagonal_numbers
       elif [ "$TASK" = "S" ] || [ "$TASK" = "s" ]; then
           echo "You selected: Square Numbers"
           square_numbers
      elif [ "$TASK" = "Q" ] || [ "$TASK" = "q" ]; then
           echo "You selected: Quadratic Sequence"
           quadratic_sequence
      fi

        while true; do
            read -p 'Would you like to continue with another task? Y/N: ' continue_task

            if [ "$continue_task" = "Y" ] || [ "$continue_task" = "y" ]; then
                echo " "
                echo "Select another task"
                break
            elif [ "$continue_task" = "N" ] || [ "$continue_task" = "n" ]; then
                exit 0
            else
                echo "Invalid response"
            fi
        done
    done
}

main
