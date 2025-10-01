#!/bin/bash

# Create logs directory if it doesn't exist
mkdir -p ./srcs/logs

# Create log files if they don't exist
touch ./srcs/logs/access.log
touch ./srcs/logs/error.log

# Set appropriate permissions (optional, adjust as needed)
chmod 777 ./srcs/logs/access.log
chmod 777 ./srcs/logs/error.log
