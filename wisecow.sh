#!/bin/bash
# Wisecow application from https://github.com/nyrahul/wisecow (AccuKnox assignment source)
SRVPORT=4499
RSPFILE=response

rm -f $RSPFILE
mkfifo $RSPFILE

handleRequest() {
  read line
  echo "$line" >&2
  mod=$(fortune)
  echo -e "HTTP/1.1 200 OK\n\n<pre>$(cowsay "$mod")</pre>" > $RSPFILE
}

echo "Wisecow listening on port=$SRVPORT..."
while true; do
  cat $RSPFILE | nc -lN $SRVPORT | handleRequest
done
