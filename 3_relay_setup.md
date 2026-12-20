# Relay setup

`Read time: <2 minutes`

Every time Transmitter Program is launched, it exports your TFC profile(s) and contact information to Relay Program. This ensures Relay Program is able to communicate with your contacts by setting up Onion Services for each profile.

For TFC to work, the **Relay Setup Data** needs to be available for Relay Program. Since the **data diode** is not reliable data transfer mechanism, and since it prevents Relay Program from telling Transmitter it successfully received the data, you will have to confirm this by typing the  [confirmation code](15_security_design_14_data_diode_reliability.md#confirmation-codes) from the Relay Program into the Transmitter Program:

![0_startup_relay_setup.png](images/3_relay_setup/0_startup_relay_setup.png)

> [!TIP]
> If the Relay Program did not receive the **Relay Setup Data**, you can resend it with the <kbd>Resend&nbsp;Relay&nbsp;Setup&nbsp;Data</kbd> button on Transmitter Program.

> [!TIP]
> Sometimes the Relay Setup Status progress bar can appear stuck. You can try pressing the <kbd>Reconnect</kbd> button on Relay Program to relaunch the Onion Services.

Once the **confirmation code** has been entered, Relay Program will dismiss the **Relay Setup Status** popover, and Transmitter Program will first show the message `Complete` on the progress bar (below) and then move to the next screen.

# Manual relaunch

There are situations where you may need to relaunch the Relay Program. E.g. updating the Networked Computer's operating system often requires restarting the computer.

Once you've relaunched the Relay Program, you can export the Relay Setup Data to Relay Program manually by 

1. Pressing the <kbd>Relay Setup</kbd> button in the <kbd>≡</kbd>-menu,

![1_relay_setup_location.png](images/3_relay_setup/1_relay_setup_location.png)


2. Pressing the <kbd>Resend Relay Setup Data</kbd> button and authenticating if necessary, and

![2_send_relay_setup_data_button.png](images/3_relay_setup/2_send_relay_setup_data_button.png)

3. Entering the confirmation code from Relay Program into Transmitter Program.

![3_confirmation_code_input.png](images/3_relay_setup/3_confirmation_code_input.png)

This will allow Relay Program to relaunch the Onion Services.
