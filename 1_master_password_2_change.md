# Changing master password

`Read time: <1 minute`

Changing your master password will fully re-encrypt all databases with new key. This may take a moment if your log file is large.

You can change your master password by clicking the <kbd>Change&nbsp;Master&nbsp;Password</kbd> button in the <kbd>≡</kbd>-menu. 

![4_change_pwd_location.png](images/1_master_password/4_change_pwd_location.png)

Next, type the current master password, the new master password twice, and press the <kbd>OK</kbd> button.

![5_change_pwd_popover.png](images/1_master_password/5_change_pwd_popover.png)


>[!Tip]
>You can also launch the password change with a command:
>  - `/passpwd tx` for Transmitter Program
>  - `/passpwd rx` for Receiver Program.

>[!Note]
>The master password must be updated separately for Receiver Program. You can do that from the Receiver Program's <kbd>≡</kbd>-menu.

>[!Note]
>Changing the master password on Transmitter Program is not allowed while Traffic Masking is enabled.
