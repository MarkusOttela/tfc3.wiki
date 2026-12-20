# Data diode configuration

`Read time: <2 minutes`


## Configuring the serial interfaces

The serial interfaces can be adjusted by first clicking the button with the diode symbol in the Transmitter Program:

![0_packet_log_location.png](images/14_tfc_settings/data_diode_configuration/0_packet_log_location.png)

Next, click the <kbd>Configure&nbsp;Data&nbsp;Diode</kbd> button.

![1_configure_data_diode.png](images/14_tfc_settings/data_diode_configuration/1_configure_data_diode.png)

In the **Configure Data Diode** menu, you can
  * Assign names to the interfaces (optional).
  * Enable or disable the serial interface.
  * Change the serial interface device.
  * Add new interfaces by clicking the <kbd>+</kbd> button at the bottom.

![2_add_second_interface.png](images/14_tfc_settings/data_diode_configuration/2_add_second_interface.png)

Once you've specified the data diodes, press the <kbd>Save</kbd> button.

![3_save_changes.png](images/14_tfc_settings/data_diode_configuration/3_save_changes.png)

>[!Note]
>While the serial interface settings are not related to Qubes-isolated or Local Testing configurations, they have been taken into account in the Local Testing layout with data diode simulators.
>
>After adding more serial interfaces and saving changes, the data diode simulator will display the new data diodes as pill buttons. You can switch between diodes, arm packet drops, malform packets, and test stability.
>![4_second_diode_visible.png](images/14_tfc_settings/data_diode_configuration/4_second_diode_visible.png)


## Global serial interface settings

As all three computers must use the same serial baud rate and error correction value, these settings are adjusted from [Transmitter Settings](14_tfc_settings_1_transmitter_settings.md).


## JSON files

To ensure packet drops involving commands that edit the serial interface-related settings can't soft-lock your endpoint, these settings are stored in unencrypted settings files on each device. The settings files are specified in the table below:

| Computer             | Settings file                              |
|----------------------|--------------------------------------------|
| Source Computer      | `~/.tfc/user_data/tx_serial_settings.json` |
| Networked Computer   | `~/.tfc/user_data/rp_serial_settings.json` |
| Destination Computer | `~/.tfc/user_data/rx_serial_settings.json` |

The contents of the files look like this:

![5_json_file.png](images/14_tfc_settings/data_diode_configuration/5_json_file.png)

If you can't seem to send data between the computers, you can try to reset the serial baud rate and error correction values to their defaults or use an even lower [supported baud rate](15_security_design_14_data_diode_reliability.md#baud-rate).
