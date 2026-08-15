# Layer 1
#!/bin/bash
set -u
usage(){
    echo "source: directory to backup" 
    echo "dest: where to store the backup archive"
    echo "restore : path to a backup archive to restore"
    echo "restore to : where to extract the restored archieve"
}

#Defaults
SOURCE=""
DEST=""
RESTORE_FILE=""
RESTORE_TO=""

# parse arguments using while + case + shift
while  [ $# -gt 0 ]; do
    case "$1" in 
        --source)
            SOURCE=$2
            shift 2
            ;;
        --dest)
            DEST=$2
            shift 2
            ;;
        --restore)
            RESTORE_FILE=$2
            shift 2
            ;;
        --restore-to)
            RESTORE_TO=$2
            shift 2
            ;;
        *)
            usage
            exit 1
            ;;
    esac
done

if [ -z "$RESTORE_FILE" ]; then
    echo "continue to backup"
else
    if [ -z "$RESTORE_TO" ]; then 
        echo "Error: --restore-to is required when using --restore"
        exit 1
    fi
    mkdir -p ${RESTORE_TO}
    tar -xzf "${RESTORE_FILE}" -C "${RESTORE_TO}"
    if [ $? -eq 0 ]; then 
        echo "Success"
    else
        echo "Fail"
    fi
    exit 0
fi 

if [ -z "$SOURCE" ] || [ -z "$DEST" ]; then
    echo "Error: Either --source or --dest is misisng"
    exit 1
fi

mkdir -p $DEST
TIMESTAMP=$(date +'%Y%m%d_%H%M%S')
backup_name=backup_${TIMESTAMP}.tar.gz
tar -czf "${DEST}/${backup_name}" -C $(dirname "$SOURCE") $(basename "$SOURCE") 

ls -la $DEST

