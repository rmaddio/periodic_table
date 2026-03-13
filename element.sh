#!/usr/bin/bash

PSQL="psql -X --username=freecodecamp --dbname=periodic_table --tuples-only -c"

MAIN_MENU(){
  # Check if an argument is provided
  if [[ -z $1 ]]; then
    echo -e "\nPlease provide an element as an argument.\n"

  else
    PRINT_ELEMENT $1
  fi
}

MAIN_MENU