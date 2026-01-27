#!/usr/bin/env bash

VERSION="Version: 1.0"
FOLDER="$HOME/Documents"
DEFAULT="$HOME"/*/

shelp(){
    cat <<EOF
    Format to use: bash $0 [options]
    Default Input: /home/user/*/<files>
    Default Output: /home/user/Documents/<folders>

    Options:
        -h, --help         Show help
        -d, --directory    Directory (input)
        -o, --output       Directory (Output)
        --version          Show Version
EOF
}

while [[ $# -gt 0 ]]; do
    case "$1" in
        -h|--help)
            shelp
            exit 0
            ;;

        --version)
            echo $VERSION
            exit 0
            ;;

        -d|--directory)
            DEFAULT="$2"
            shift 2
            ;;

        -o|--output)
            FOLDER="$2"
            shift 2
            ;;

    *)
        echo "Unavailable Option: $1"
        echo "Please check the help page"
        shelp
        exit 1
        ;;
    esac
done

# Folder Creator
mkdir -p $FOLDER/pdfs
mkdir -p $FOLDER/texts
mkdir -p $FOLDER/docs
mkdir -p $FOLDER/spreadsheets
mkdir -p $FOLDER/apresentations

# Move all files to the correct folder
mv $DEFAULT*.txt $FOLDER/texts 
mv $DEFAULT*.pdf $FOLDER/pdfs 
mv $DEFAULT*.docx $FOLDER/docs 
mv $DEFAULT*.xlsx $FOLDER/spreadsheets 
mv $DEFAULT*.pptx $FOLDER/apresentations

