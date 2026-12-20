# Locking TFC

`Read time: <1 minute`


TFC's session can be locked by clicking the lock icons in the top headers of the Transmitter and Receiver Programs.

![0_lock_screen_button_location.png](images/13_misc/3_lock_screen/0_lock_screen_button_location.png)

Clicking the Transmitter Program's lock button will lock both the Transmitter Program and the Receiver Program.

![1_transmitter_lock_button.png](images/13_misc/3_lock_screen/1_transmitter_lock_button.png)

Clicking the Receiver Program's lock button only locks the Receiver Program. The button is mainly used in case there's a packet drop.

![2_receiver_lock_button.png](images/13_misc/3_lock_screen/2_receiver_lock_button.png)


## Auto-locking

By default, TFC locks the Transmitter and Receiver Programs after 5 minutes of idle time. The Transmitter Program looks at mouse movements and button presses to determine idle time. The Receiver Program isn't expected to be manually operated, so user activity is inferred from non-traffic-masking messages, files, and commands you've sent from the Transmitter Program.

In the Transmitter Program's settings, you can set the auto-lock time to any value between 1 second and 604,800 seconds (1 week).
