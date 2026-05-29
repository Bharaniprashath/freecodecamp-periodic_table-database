#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

SYMBOL=$1

DISPLAY_DATA(){
  if [[ -z $DATA ]]
  then
    echo "I could not find that element in the database."

  else
    while IFS="|" read AN ICON ELEMENT
    do
      ATOMIC_NUMBER=$AN
      NAME=$ELEMENT
      NSYMBOL=$ICON
    done <<< "$1"
    
    # while IFS="|" read AM MPC BPC TPID
    # do
    #   ATOMIC_MASS=$AM
    #   MELTING_POINT=$MPC
    #   BOILING_POINT=$BPC
    #   TYPE_ID=$TPID
    # done < <($PSQL "SELECT atomic_mass, melting_point_celsius, boiling_point_celsius, type_id FROM properties WHERE atomic_number=$ATOMIC_NUMBER;")

    # TYPE=$($PSQL "SELECT type FROM types WHERE type_id=$TYPE_ID")

    # echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($NSYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius."
  fi
}

#if the argument is passed
if [[ ! -z $SYMBOL ]]
then

#if input is not a number
if [[ ! $SYMBOL =~ ^[0-9]+$ ]]
then

  #if input is greater than two letter
  if [[ ${#SYMBOL} -gt 2 ]]
  then
  DATA=$($PSQL "SELECT * FROM elements WHERE name='$SYMBOL';")
  DISPLAY_DATA $DATA

  #if input is less than two letter
  else
  DATA=$($PSQL "SELECT * FROM elements WHERE symbol='$SYMBOL';")
  DISPLAY_DATA $DATA
  fi

#if input is number
else
  DATA=$($PSQL "SELECT * FROM elements WHERE atomic_number=$SYMBOL;")
  DISPLAY_DATA $DATA
fi

else
  echo "Please provide an element as an argument."
fi



