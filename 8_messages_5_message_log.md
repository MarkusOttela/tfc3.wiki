# Message log

`Read time: <2 minutes`

The message log is an opt-in feature for storing conversations.

TFC aims to be secure by default, and to maximize forward secrecy, messages are not logged by default. This ensures that even if the endpoint is physically compromised, not only have the old message encryption keys been overwritten, but there also exist no copies of the messages that could be decrypted with the user's TFC master password.


## 1. Alice enables logging

In our example, Alice decides to enable logging with Bob. She first opens **Contact Settings** by clicking Bob's name in the conversation.

She then enables the Message logging toggle and presses the <kbd>Save</kbd> button.

![0_enable_message_logging.png](images/8_messages/5_message_log/0_enable_message_logging.png)


## 2. Alice notifies Bob about it

Alice notifies Bob about doing this to ensure Bob knows that forward secrecy is now limited.

![1_alice_notifies_bob.png](images/8_messages/5_message_log/1_alice_notifies_bob.png)


## 3. Restoring history after restart

When Alice restarts TFC, she can load the past history by clicking the <kbd>⋮</kbd> button and, after that, clicking the <kbd>Load&nbsp;History</kbd> button and authenticating if necessary.

![2_post_restart_history_loading.png](images/8_messages/5_message_log/2_post_restart_history_loading.png)

This loads the conversation history and displays it in her Transmitter and Receiver programs.

![3_reloaded_history.png](images/8_messages/5_message_log/3_reloaded_history.png)
