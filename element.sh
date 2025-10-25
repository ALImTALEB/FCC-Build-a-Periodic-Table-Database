if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit 0
fi

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ $1 =~ ^[0-9]+$ ]]
  then
    atomic_number=$($PSQL "SELECT atomic_number FROM elements WHERE atomic_number=$1;")
    name=$($PSQL "SELECT name FROM elements WHERE atomic_number=$1;")
    symbol=$($PSQL "SELECT symbol FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE atomic_number=$1;")
    type=$($PSQL "SELECT type FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE atomic_number=$1;")
    atomic_mass=$($PSQL "SELECT atomic_mass FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE atomic_number=$1;")
    melting_point_celsius=$($PSQL "SELECT melting_point_celsius FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE atomic_number=$1;")
    boiling_point_celsius=$($PSQL "SELECT boiling_point_celsius FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE atomic_number=$1;")
      if [[ -z "$name" || -z "$symbol" || -z "$atomic_number" ]]
      then
         echo "I could not find that element in the database."
      else
        echo -e "The element with atomic number $atomic_number is ${name} ($symbol). It's a $type, with a mass of $atomic_mass amu. $name has a melting point of $melting_point_celsius celsius and a boiling point of $boiling_point_celsius celsius."
      fi
  else if [[ ${#1} -eq 1 || ${#1} -eq 2 ]]
    then
      atomic_number=$($PSQL "SELECT atomic_number FROM elements WHERE symbol='$1';")
      name=$($PSQL "SELECT name FROM elements WHERE symbol='$1';")
      symbol=$($PSQL "SELECT symbol FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE symbol='$1';")
      type=$($PSQL "SELECT type FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE symbol='$1';")
      atomic_mass=$($PSQL "SELECT atomic_mass FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE symbol='$1';")
      melting_point_celsius=$($PSQL "SELECT melting_point_celsius FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE symbol='$1';")
      boiling_point_celsius=$($PSQL "SELECT boiling_point_celsius FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE symbol='$1';")
      if [[ -z "$name" || -z "$symbol" || -z "$atomic_number" ]]
      then
        echo "I could not find that element in the database."
      else
          echo -e "The element with atomic number $atomic_number is ${name} ($symbol). It's a $type, with a mass of $atomic_mass amu. $name has a melting point of $melting_point_celsius celsius and a boiling point of $boiling_point_celsius celsius."
      fi
    else
      atomic_number=$($PSQL "SELECT atomic_number FROM elements WHERE name='$1';")
      name=$($PSQL "SELECT name FROM elements WHERE name='$1';")
      symbol=$($PSQL "SELECT symbol FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE name='$1';")
      type=$($PSQL "SELECT type FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE name='$1';")
      atomic_mass=$($PSQL "SELECT atomic_mass FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE name='$1';")
      melting_point_celsius=$($PSQL "SELECT melting_point_celsius FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE name='$1';")
      boiling_point_celsius=$($PSQL "SELECT boiling_point_celsius FROM elements FULL JOIN properties USING (atomic_number) FULL JOIN types USING (type_id) WHERE name='$1';")
      if [[ -z "$name" || -z "$symbol" || -z "$atomic_number" ]]
      then
        echo "I could not find that element in the database." 
      else
        echo -e "The element with atomic number $atomic_number is ${name} ($symbol). It's a $type, with a mass of $atomic_mass amu. $name has a melting point of $melting_point_celsius celsius and a boiling point of $boiling_point_celsius celsius."
      fi
fi
fi
