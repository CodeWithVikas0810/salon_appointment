#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=salon -t --no-align -c"

Salon(){
SERVICES=$($PSQL "SELECT service_id || ') ' || name FROM services ORDER BY service_id");
echo $SERVICES;
echo "choose a service";
read SERVICE_ID_SELECTED;

SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id=$SERVICE_ID_SELECTED")


if [[ -z $SERVICE_NAME ]]
then
  echo "invalid service name";
  Salon
else
  echo "Your service is coming"
  echo "Enter your number"
  read CUSTOMER_PHONE;
  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone='$CUSTOMER_PHONE'")

  if [[ -z $CUSTOMER_NAME ]]
  then
    echo "Enter your name"
    read CUSTOMER_NAME;
    CUSTOMER_INFO=$($PSQL "INSERT INTO customers(phone,name) VALUES('$CUSTOMER_PHONE','$CUSTOMER_NAME')");
  fi
  echo "Enter a time";
  read SERVICE_TIME;

  CUSTOMER_ID=$($PSQL "SELECT customer_id FROM customers WHERE phone='$CUSTOMER_PHONE'")

  INSERT_APPOINTMENT=$($PSQL "INSERT INTO appointments(customer_id,service_id,time) VALUES($CUSTOMER_ID,$SERVICE_ID_SELECTED,'$SERVICE_TIME')");

  echo "I have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME.";
fi

}

Salon