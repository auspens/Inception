#!/bin/bash

if [ ! -d "/home/${USER}/data" ]; then
        mkdir ~/data
        mkdir ~/data/wordpress
fi
if [ ! -d "/home/${USER}/data/db_volume" ]; then
        mkdir ~/data/db_volume
fi
if [ ! -d "/home/${USER}/data/wp_volume" ]; then
        mkdir ~/data/wp_volume
fi


