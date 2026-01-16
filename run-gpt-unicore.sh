#!/bin/bash
export PATH=$HOME/unicore-ucc-10.1.1/bin:$PATH
SESSION_NAME="gpt"

#Cleanup older screen sessions
#echo "Will clean older screen sessions with this name"
screen -ls | grep $SESSION_NAME | cut -d. -f1 | xargs -I {} screen -S {} -X quit

echo "Submitting a job..."
export JOB_NAME=$(ucc run -K -a -s JURECA ./run-gpt-on-jureca.u -Z group:westai0035)
echo "Got a job. It's $JOB_NAME. Waiting for it to be queued".
ucc job-status -K --wait-for QUEUED $JOB_NAME

echo "Will wait for it to start."
ucc job-status -K --wait-for RUNNING $JOB_NAME
echo "It's running. Let's get the node where it's running." 
export JOB_NODE=$(ucc rest -K get $JOB_NAME/details  | grep -i \"NodeList\"\: | cut -f4 -d" " | sed 's/^"//' | sed 's/\",.*$//')
echo "It's running on $JOB_NODE .."

# Start a new screen session
echo "Creating a new screen session with the name $SESSION_NAME.."
screen -dmS $SESSION_NAME

# Attach to the screen session and run the reverse ssh
echo "Attaching the reverse port connection script to the screen session"
screen -S $SESSION_NAME -X stuff "./connect-to-jureca.sh $JOB_NODE 8202 ^M"

# Detach from the screen session
#echo "Detaching from the screen session. Do I have to?"
#screen -dS $SESSION_NAME
# ~/synapse/bin/client -base-url http://localhost:8202/v1 -server-url ws://134.94.199.27:8080/ws -ws-auth-key &


if pgrep -f "client -base-url http://localhost:8202/v1 -server-url ws://134.94.199.27:8080/ws -ws-auth-key potato" > /dev/null
then
    echo "Client is already running. Killing it first..."
    pkill -f "client -base-url http://localhost:8202/v1 -server-url ws://134.94.199.27:8080/ws -ws-auth-key potato"
fi

echo "Starting client..."
~/synapse/bin/client -base-url http://localhost:8202/v1 -server-url ws://134.94.199.27:8080/ws -ws-auth-key potato &
