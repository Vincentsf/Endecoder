#!/usr/bin/bash

echo "##########################################################"
echo
echo "                    THE ENDECODER"
echo
echo "##########################################################"

echo "Choose the options:"
echo "1. Encode"
echo "2. Decode"
echo "3. Exit"

read -p "Enter the option that is given above: " opt

if (( opt < 1 || opt > 3 ))
then
    echo "Invalid option."
    exit 1
fi

if (( opt == 1 ))
then
    read -p "Enter the message that needs to be encoded: " txt
    read -p "Enter the number of times that it should be encoded (0-5): " num

    if (( num < 0 || num > 5 ))
    then
        echo "Invalid encoding count."
        exit 1
    fi

    encoded="$txt"

    for (( i=1; i<=num; i++ ))
    do
        encoded=$(echo -n "$encoded" | base64 -w 0)
    done

    echo
    echo "The encoded text is:"
    echo "$encoded"

elif (( opt == 2 ))
then
    read -p "Enter the Base64 text to decode: " txt
    read -p "Enter the number of decoding rounds (0-5): " num

    if (( num < 0 || num > 5 ))
    then
        echo "Invalid decoding count."
        exit 1
    fi

    decoded="$txt"

    for (( i=1; i<=num; i++ ))
    do
        decoded=$(echo -n "$decoded" | base64 -d 2>/dev/null)

        if (( $? != 0 ))
        then
            echo "Error: Invalid Base64 input or incorrect decoding rounds."
            exit 1
        fi
    done

    echo
    echo "The decoded text is:"
    echo "$decoded"

elif (( opt == 3 ))
then
    echo "Exiting..."
    exit 0
fi
