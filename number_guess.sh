#! /bin/bash
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

echo -e "Enter your username:"
read USERNAME

#Check if user exists in DB
USER_RESULT=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")
if [[ -z $USER_RESULT ]]
then
  USER_INSERT_RESULT=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME') RETURNING user_id")
  read USER_ID GARBAGE <<< $USER_INSERT_RESULT
  echo -e "Welcome, $USERNAME! It looks like this is your first time here."
else
  USER_ID="$USER_RESULT"
  USER_GAMES_RESULT=$($PSQL "SELECT COUNT(game_id), MIN(guesses) FROM games WHERE user_id=$USER_ID")
  IFS='|' read GAMES BEST_GUESS <<< $USER_GAMES_RESULT 
  echo -e "Welcome back, $USERNAME! You have played $GAMES game$([[ $GAMES -ne 1 ]] && echo "s"), and your best game took $BEST_GUESS guesses."
echo
fi


SECRET_NUMBER=$((RANDOM % 1000 + 1))
#echo secret number for testing purposes
#echo $SECRET_NUMBER
WON=1
GUESSES=0
#loop until user has guessed the correct number
while [[ $WON -eq 1 ]]
do
  echo -e "Guess the secret number between 1 and 1000:"
  read INPUT
  (( GUESSES++ ))
  while [[ ! $INPUT =~ ^[0-9]+$ ]]
  do
      echo -e "That is not an integer, guess again:"
      read INPUT
      (( GUESSES++ ))
  done
  if (( SECRET_NUMBER == INPUT ))
  then
    WON=0
    echo -e "You guessed it in $GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
    #Add game result to DB
    INSERT_GAME_RESULT=$($PSQL "INSERT INTO games(user_id, guesses) VALUES($USER_ID, $GUESSES)")
  elif (( SECRET_NUMBER > INPUT ))
  then
    echo -e "It's higher than that, guess again:"
  else
    echo -e "It's lower than that, guess again:"
  fi
done 
