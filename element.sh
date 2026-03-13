#!/usr/bin/bash

PSQL="psql -X --username=freecodecamp --dbname=periodic_table --tuples-only -c"

MAIN_MENU(){
  # Check if an argument is provided
  if [[ -z "$1" ]]; then
    echo "Please provide an element as an argument."
  else
    PRINT_ELEMENT $1
  fi
}

PRINT_ELEMENT(){
  if [[ "$1" =~ ^[0-9]+$ ]]; then
    QUERY_RESULT=$($PSQL "SELECT elements.atomic_number, elements.name, elements.symbol, types.type,  properties.atomic_mass, properties.melting_point_celsius, properties.boiling_point_celsius  FROM elements JOIN properties ON elements.atomic_number = properties.atomic_number JOIN types ON properties.type_id = types.type_id  WHERE properties.atomic_number=$1")
  elif [[ "$1" =~ ^[A-Z] && ${#1} -gt 2 ]]; then
    QUERY_RESULT=$($PSQL "SELECT elements.atomic_number, elements.name, elements.symbol, types.type,  properties.atomic_mass, properties.melting_point_celsius, properties.boiling_point_celsius  FROM elements JOIN properties ON elements.atomic_number = properties.atomic_number JOIN types ON properties.type_id = types.type_id  WHERE elements.name='$1'")
  elif [[ "$1" =~ ^[A-Z][a-z]{0,1} ]]; then
    QUERY_RESULT=$($PSQL "SELECT elements.atomic_number, elements.name, elements.symbol, types.type,  properties.atomic_mass, properties.melting_point_celsius, properties.boiling_point_celsius  FROM elements JOIN properties ON elements.atomic_number = properties.atomic_number JOIN types ON properties.type_id = types.type_id  WHERE elements.symbol='$1'")
  else
    echo 'TODO'
  fi
  if [[ -z "$QUERY_RESULT" ]]; then
    echo "I could not find that element in the database."
  else
    read -r ATOMIC_NUMBER BAR NAME BAR SYMBOL BAR TYPE BAR ATOMIC_MASS BAR MELTING_POINT_CELSIUS BAR BOILING_POINT_CELSIUS  <<< "$QUERY_RESULT"
    echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT_CELSIUS celsius and a boiling point of $BOILING_POINT_CELSIUS celsius."
  fi
}


MAIN_MENU $1