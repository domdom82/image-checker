#!/bin/bash

function usage() {
  echo "Extract a Docker image to a tar file and run the image checker container with the tar file mounted."
  echo "When the shell appears, enter 'extract' to extract the image contents to the /image directory."
  echo "Usage: $0 <docker-image-name>"
  echo "Example: $0 my-docker-image:latest"
  exit 1
}

if [ $# -lt 1 ]; then
    usage
fi

# Read docker image name from argument
IMAGE_NAME="$1"

# Create a container from the image
CONTAINER_ID=$(docker create "$IMAGE_NAME")

# Check if the container was created successfully
if [ -z "$CONTAINER_ID" ]; then
    echo "Error: Failed to create container from image '$IMAGE_NAME'."
    exit 1
fi

# Export to tar file
TAR_FILE="${IMAGE_NAME//[:\/]/_}.tar"
docker export "$CONTAINER_ID" -o "$TAR_FILE"

# Check if the tar file was created successfully
if [ ! -f "$TAR_FILE" ]; then
    echo "Error: Failed to export container to tar file '$TAR_FILE'."
    exit 1
fi

# Remove the container
docker rm "$CONTAINER_ID" > /dev/null

# Run the image checker container with the tar file mounted
docker run -it -v "$(pwd)/$TAR_FILE":/tmp/image.tar image-checker:latest

# Clean up the tar file after use
rm "$TAR_FILE"