# Master password

`Read time: <5 minutes`

The master password used in Transmitter and Receiver Programs protects all persistent user data including encryption keys, log files, profiles, contact lists, group data, and all settings excluding the ones related to serial interface.

> [!Caution]
> There is no password recovery. Forgetting the TFC master password renders all user data inaccessible.


## Master password setup

During first launch, Transmitter and Receiver Program prompt you to enter and confirm the master password:

![0_registration_screen.png](images/1_master_password/0_registration_screen.png)


An empty password can be entered, but the application warns that doing so is **unsafe**. This is especially true if OS does not use [Full Disk Encryption](https://en.wikipedia.org/wiki/Disk_encryption#Full_disk_encryption). 


> [!NOTE]
>Make sure to close all other programs before generating the password. This ensures the password protection can use as much RAM as the system has available.
 
After the new password is entered twice successfully, the programs find the appropriate key derivation settings so that login time with the computer takes between three and four seconds: The faster the hardware and the more RAM it has, the harder it is for a physical attacker to try different passwords. Finding these settings takes about ten seconds, but sometimes the automatic search can get side-tracked due to unpredictable system loads, so please be patient and go grab a cup of coffee.


## Automatic password generation

> [!Caution]
>The generated password will be visible on screen. Thus, you must be alone when using this feature.

You can press the <kbd>Generate&nbsp;Password</kbd> button to generate a secure 10-word passphrase. After pressing the button, move the accent colored slider to reveal the password. Keep the password as dim as possible, and write it down so you can over time memorize it. Triple-check that you wrote it correctly as you can't access it after pressing <kbd>Done</kbd>. Keep the password in a safe or in your wallet, and move it to a more secure location, or dispose of it as soon as you have memorized it. 

![1_generate_master_password.png](images/1_master_password/1_generate_master_password.png)


## Login

After setting the master password, the Transmitter and Receiver Programs ask you to enter it on every subsequent time the application is launched.

![3_login_screen.png](images/1_master_password/3_login_screen.png)
