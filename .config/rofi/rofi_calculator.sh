#!/usr/bin/env bash

previous_expression=""

while true; do
    if [[ -n "$previous_expression" ]]; then
        # Pass the filter as an explicitly quoted string.
        expression=$(
            rofi -dmenu \
                -p "Calculate" \
                -filter "\"$previous_expression\""
        )
    else
        expression=$(
            rofi -dmenu \
                -p "Calculate"
        )
    fi

    # Exit when Rofi is cancelled or input is empty
    [[ -z "$expression" ]] && exit 0

    # Allow calculator characters only
    if [[ ! "$expression" =~ ^[-0-9+*/%().^[:space:]]+$ ]]; then
        rofi -e "Invalid expression"
        previous_expression="$expression"
        continue
    fi

    # Calculate the expression
    if ! result=$(
        printf 'scale=10;\n%s\n' "$expression" |
            bc -l 2>&1
    ); then
        rofi -e "Calculation error: $result"
        previous_expression="$expression"
        continue
    fi

    # Detect errors reported by bc
    if [[ "$result" == *"error"* ||
          "$result" == *"Error"* ||
          "$result" == *"syntax"* ||
          "$result" == *"Syntax"* ]]; then
        rofi -e "Calculation error: $result"
        previous_expression="$expression"
        continue
    fi

    # Remove unnecessary trailing zeroes
    result=$(
        printf '%s\n' "$result" |
            sed -E \
                -e 's/(\.[0-9]*[1-9])0+$/\1/' \
                -e 's/\.0+$//' \
                -e 's/\.$//'
    )

    # Copy the result to the Wayland clipboard
    if command -v wl-copy >/dev/null 2>&1; then
        printf '%s' "$result" | wl-copy
    fi

    choice=$(
        printf '%s\n' \
            "Calculate again with result: $result" \
            "Calculate again with previous formula: $expression" |
            rofi -dmenu \
                -p "$expression = $result"
    )

    case "$choice" in
        "Calculate again with result: $result")
            previous_expression="$result"
            ;;

        "Calculate again with previous formula: $expression")
            previous_expression="$expression"
            ;;

        *)
            exit 0
            ;;
    esac
done
