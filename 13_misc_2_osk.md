# On-screen keyboard (OSK)

`Read time: <2 minutes`



To thwart hardware keyloggers, the Transmitter Program offers an on-screen keyboard with adjustable security features.


## How to open the keyboard

The on-screen keyboard can be opened by clicking the <kbd>On-Screen&nbsp;Keyboard</kbd> button in the <kbd>≡</kbd> menu.

![0_osk_location.png](images/13_misc/2_osk/0_osk_location.png)

## The on-screen keyboard

The on-screen keyboard mimics a US layout with some extra symbols and minor adjustments to make it fit a grid.
```
~!@#$%^&*()_+{
`1234567890-=}
qwertyuiop[]\|
asdfghjkl;:'"€
zxcvbnm,.<>/?£
```

The keyboard works only for typing messages to contacts.

![1_osk_overview.png](images/13_misc/2_osk/1_osk_overview.png)

## Security features

### Contrast adjustment

TFC's OSK provides sliders that allow you to control
  * **OSK shade:** The background color around the keys (from black to gray to white).
  * **Key shade:** The key color (from black to gray to white).
  * **Cursor shade:** The color of the custom cursor (from black to gray to white).
  * **Key contrast:** The shade of the key text and key outline.
  * **Cursor contrast:** The shade of the custom cursor's outline.
  * **Font size:** The size of symbols on keys.

To maximize OSK security, disable key animation and set
* All shades to the same value,
* The contrast of keys and cursor as low as you can, and
* The font size as small as you can still read.

These adjustments, when paired with chat bubble contrast adjustments, can make it much harder to spy on typed messages with hidden cameras and [TEMPEST](https://en.wikipedia.org/wiki/Tempest_(codename))-style attacks.

>[!Warning]
>**Caveat emptor:** We have not quantified the TEMPEST/visual collection security claims in any way. This is best-effort security, offered as is.

![2_contrast_adjustment.jpg](images/13_misc/2_osk/2_contrast_adjustment.jpg)
<sup>Photographed display, as the screenshot tool did not capture the cursor (located over the <kbd>Space</kbd> button).</sup>


### Layout randomization

Toggling **Randomize** on will randomize the layout after every keypress. This provides protection against hardware touchscreen loggers and hardware mouse loggers, but it will make typing **much** slower.

![3_layout_randomization.jpg](images/13_misc/2_osk/3_layout_randomization.jpg)
