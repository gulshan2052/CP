if [ "$#" -lt 1 ] || [ "$#" -gt 2 ]; then
    echo "Usage: run <source_file_name> [-c]"
    exit 1
fi

if [ "$#" -eq 2 ]; then
    if [ "$2" = "-c" ]; then
        xclip -selection clipboard -o > input.txt
    else
        echo "Invalid option: $2"
        echo "Usage: run <source_file_name> [-c]"
        exit 1
    fi
fi

if [ ! -e "Codes/$1.cpp" ]; then
    echo "File not found"
    exit 1
fi

rm -f a.out

error_message=$(g++ "Codes/$1.cpp" 2>&1)

if [ $? -ne 0 ]; then
    echo "Compilation failed"
    echo "$error_message"
    exit 1
fi

./a.out < input.txt > output.txt

rm -f a.out
