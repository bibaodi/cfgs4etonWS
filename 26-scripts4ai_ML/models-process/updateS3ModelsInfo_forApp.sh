#!/bin/bash
set -e  # exit on error

#!/bin/env bash
# eton@v1.0-260312


# Configuration
_dst_filename='models_information.json'
#_dst_filename='models_infomations.json'

_DEST_BUCKET="yingling-s3test"
_S3_PREFIX="Test-Models" # test env
#_S3_PREFIX="Models" # prod env #S3_DEST="s3://yingling-s3test/Models/${_dst_filename}"
S3_DEST="s3://${_DEST_BUCKET}/${_S3_PREFIX}/${_dst_filename}"
AUTHOR="${USER:-unknown}"
VERSION="1.0"

# Functions
usage() {
    echo "Usage: $0 <local-file>"
    exit 1
}

confirm() {
    read -r -p "Upload '$1' to '$2'? (y/n): " response
    case "$response" in
        [yY][eE][sS]|[yY]) return 0 ;;
        *) return 1 ;;
    esac
}

upload_file() {
    local src="$1"
    local dst="$2"
    echo "Uploading $src to $dst ..."
    aws s3 cp "$src" "$dst" --metadata "author=$AUTHOR,version=$VERSION" --acl public-read
}

# Main
main() {
    if [ $# -ne 1 ]; then
        usage
    fi

    local src="$1"
    if [ ! -f "$src" ]; then
        echo "Error: File '$src' not found."
        exit 1
    fi

    if confirm "$src" "$S3_DEST"; then
        upload_file "$src" "$S3_DEST"
        echo "Upload completed. ACL set to public-read."
        # Optionally print public URL
        echo "Public URL: https://${_DEST_BUCKET}.s3.amazonaws.com/${_S3_PREFIX}/${_dst_filename}"
	echo "https://${_DEST_BUCKET}.s3.cn-north-1.amazonaws.com.cn/${_S3_PREFIX}/${_dst_filename}"
    else
        echo "Aborted."
        exit 0
    fi
}

# Run main
main "$@"
