# The perfboard data diode

![5_ttl_adapters.jpg](images/16_data_diode_building/2_perfboard/5_ttl_adapters.jpg)


## TFC data diode comparison

| Property                                   | Breadboard                  | Perfboard                   | PCB                                    |
|--------------------------------------------|-----------------------------|-----------------------------|----------------------------------------|
| **Assembly**                               |                             |                             |                                        |
| Soldering required (tools and technique)   | **No**                      | Yes                         | Optional (can be ordered preassembled) |
| Ease of assembly                           | **Easy**                    | Difficult                   | **Easy**                               |
| Assembly time                              | **Shortest**                | Longest                     | Moderate                               |
| Finger dexterity required                  | **Low**                     | High                        | Moderate                               |
| Risk of incorrect wiring                   | High                        | Very high                   | **Low**                                |
| Availability of preassembled version       | No                          | No                          | **Yes**                                |
| **Physical properties**                    |                             |                             |                                        |
| Durability                                 | Low                         | High                        | **Highest (with case)**                |
| Dedicated case available                   | No                          | No                          | **Yes**                                |
| **Operational security**                   |                             |                             |                                        |
| Can be disassembled to hide its existence  | **Yes**                     | No                          | No                                     |
| Can be built without ordering a custom PCB | **Yes**                     | **Yes**                     | No                                     |
| Purpose apparent from construction         | **Least obvious**           | Less obvious                | Obvious                                |
| Tamper-evident sealing                     | Solidifies the construction | Solidifies the construction | **Can be applied to the case**         |

**Which one should I choose?**

* **The breadboard data diode** is an ideal version to start with. You can eventually order the PCB or build the perfboard version and reuse most of the parts.
* **The perfboard data diode** should be favored if you need a robust version and you need to hide that you're using TFC / the data diode.
* **The PCB data diode** should be favored when you need a long-term solution and using TFC doesn't need to remain a secret from everyone.


## Required tools

| PCS | Item                          | Notes                                                                     |
|-----|-------------------------------|---------------------------------------------------------------------------|
| 1   | Needle-nose pliers            | Fingers can be used in a pinch                                            |
| 1   | Flush cutters                 | Scissors can be used in a pinch                                           |
| 1   | Wire stripper                 | Scissors can be used in a pinch                                           |
| 1   | Soldering iron                |                                                                           |
| 1   | Roll of lead-free solder wire |                                                                           |
| 1   | Fume extractor                | A desk fan and good ventilation can be used in a pinch                    |
| 1   | Multimeter                    | Highly recommended for checking for solder bridges and testing continuity |
| 1   | Solder wick                   | Optional                                                                  |
| 1   | "Third hand" PCB holder       | Optional                                                                  |

## Required parts

| PCS | Item                                                                                                                                      | Recommended component                                                                                                                                                                                                                                                                                                                                                                | Notes                                                                                                            |
|-----|-------------------------------------------------------------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|------------------------------------------------------------------------------------------------------------------|
| 1   | Perfboard (0.1" / 2.54 mm pitch, min. size 15×16 holes)                                                                                   |                                                                                                                                                                                                                                                                                                                                                                                      | Individual copper pads, as the image shows. Do not buy a [stripboard](https://en.wikipedia.org/wiki/Stripboard). |
| 1   | 1×40 right-angle breakaway male pin header strip (0.1" / 2.54 mm pitch)                                                                   | [Samtec TSW-140-16-T-S-RA](https://www.google.com/search?q=TSW-140-16-T-S-RA+%28Mouser+OR+DigiKey+OR+Farnell+OR+Newark+OR+Element14+OR+%22RS+Components%22+OR+TME+OR+Arrow+OR+Avnet+OR+LCSC%29) (8.13 mm post, 5.08 mm tail)                                                                                                                                                         | Cut three 6-pin headers.                                                                                         |
| 2   | DIP-8 socket                                                                                                                              | [110-43-308-41-001000](https://www.google.com/search?q=110-43-308-41-001000+%28Mouser+OR+DigiKey+OR+Farnell+OR+Newark+OR+Element14+OR+%22RS+Components%22+OR+TME+OR+Arrow+OR+Avnet+OR+LCSC%29)                                                                                                                                                                                       | Any manufacturer will do                                                                                         |
| 2   | [HCPL-7723 optocoupler](https://www.broadcom.com/products/optocouplers/industrial-plastic/digital-optocouplers/high-speed-cmos/hcpl-7723) | [HCPL-7723-000E](https://www.google.com/search?q=HCPL-7723-000E+%28Mouser+OR+DigiKey+OR+Farnell+OR+Newark+OR+Element14+OR+%22RS+Components%22+OR+TME+OR+Arrow+OR+Avnet+OR+LCSC%29)                                                                                                                                                                                                   | [RoHS](https://en.wikipedia.org/wiki/RoHS)-compliant version                                                     |
| 4   | 0.01–0.1 µF, 50 V, X7R, non-polarized multilayer ceramic capacitor (MLCC)                                                                 | [C315C104K5R5TA](https://www.google.com/search?q=C315C104K5R5TA+%28Mouser+OR+DigiKey+OR+Farnell+OR+Newark+OR+Element14+OR+%22RS+Components%22+OR+TME+OR+Arrow+OR+Avnet+OR+LCSC%29)                                                                                                                                                                                                   |                                                                                                                  |
|     | Solid-core jumper wires                                                                                                                   | [Any jumper wire kit](https://www.amazon.com/s?k=jumper+wire+kit+U+shape)                                                                                                                                                                                                                                                                                                            | ⌀ 0.6 mm. Use the same colors as those in the USB-to-TTL cable pinout. You can also make your own.               |
| 3   | USB-to-TTL adapter                                                                                                                        | [Delock (USB-A)](https://www.delock.com/produkt/83784/merkmale.html?g=3TTL_1_2),<br/> [Waveshare (USB-A)](https://www.waveshare.com/product/usb-to-ttl-c.htm),<br/> [SparkFun (USB-A)](https://www.sparkfun.com/usb-to-ttl-serial-cable-5v-vcc.html),<br/> [FTDI (USB-A)](https://ftdichip.com/products/ttl-232r-5v/), or<br/> [FTDI (USB-C)](https://www.adafruit.com/product/4364) |                                                                                                                  |
| 1   | Header jumper (optional, for [bypassing the Networked Computer during local key exchange](2_local_key_1_setup.md#tx-rx-bridging-method-)) | [Samtec SNT-100-BK-T](https://www.google.com/search?q=SNT-100-BK-T+%28Mouser+OR+DigiKey+OR+Farnell+OR+Newark+OR+Element14+OR+%22RS+Components%22+OR+TME+OR+Arrow+OR+Avnet+OR+LCSC%29)                                                                                                                                                                                                |                                                                                                                  |

![Required parts](images/16_data_diode_building/2_perfboard/0_required_parts.jpg)

>[!Important]
>**Selecting the USB-to-TTL serial cable**
>
>The cable **MUST**
>  * Use 5 V VCC, not 3.3 V (aka 3V3).
>  * Have a 5 V-tolerant Rx pin.
>
>The cable **SHOULD**
>  * Operate at 5 V logic levels, but 3.3 V is acceptable, again provided the Rx pin is 5 V-tolerant.
>
>**Non-exhaustive** blacklist (DO NOT BUY THESE):
>* https://ftdichip.com/products/ttl-232rg-vsw3v3-we/ (3.3 V VCC)
>* https://ftdichip.com/products/ttl-232rg-vreg3v3-we/ (3.3 V VCC)
>* [FTDI Serial TTL-232 Type C 3V power/logic](https://www.adafruit.com/product/4331) (3.3 V VCC)
>* [Delock 83527](https://www.delock.com/produkt/83527/merkmale.html?setLanguage=en) (3.3 V VCC)
>* [Delock 63989](https://www.delock.com/produkt/63989/merkmale.html?setLanguage=en) (3.3 V VCC)
>* [Delock 64358](https://www.delock.com/produkt/64358/merkmale.html?setLanguage=en) (3.3 V VCC)
>
>The header's pinout matches the [FTDI-232R reference pinout](https://ftdichip.com/wp-content/uploads/2023/07/DS_TTL-232R_CABLES.pdf#page=10), but your TTL adapter's manufacturer might not respect that order. Always check the documentation before purchasing a multi-pin connector.


>[!Tip]
>**Jumper wires**<br/>Measuring and cutting the jumper wires takes a surprisingly long time. Use [this](https://www.youtube.com/watch?v=ver-Av8vr1Q) guide if necessary. You can also buy ready-made [kits](https://www.amazon.com/s?k=jumper+wire+kit+U+shape) if you don't want to make them or if you don't have pliers, cutters, and wire strippers (good-quality scissors and fingers will get the job done in a pinch).

## Ordering

>[!Caution]
>The functionality of integrated circuits (ICs), such as optocouplers and UART chips in the USB-to-TTL serial cables, is hard to audit. Thus, to avoid [supply chain attacks / shipment interdiction by nation states](https://arstechnica.com/tech-policy/2014/05/photos-of-an-nsa-upgrade-factory-show-cisco-router-getting-implant/), you should favor brick-and-mortar stores over ordering the components online.


## The circuit diagram

The circuit diagram for the data diode is as follows:

![data_diode_circuit_diagram.png](images/shared/data_diode_circuit_diagram.png)

<sup>The circuit design is based on the [USB-TTL-USB Data Diode (version 16.10.a) by someone using the pseudonym Sancho_P](https://imgur.com/a/5Cv19). The design is modified and used under the [GNU FDL v1.3](https://www.gnu.org/licenses/fdl-1.3.html).</sup>


# Building

## 1. Component / wiring preparation

Ensure the spacing between the capacitor leads is three pin pitches. Use needle-nose pliers to bend the leads if necessary.

![1_proper_capacitor_lead_width.png](images/16_data_diode_building/2_perfboard/1_proper_capacitor_lead_width.png)

The image below shows a preview of each jumper wire assembled in its place. You should cut them one by one.

![2_wiring_preview.jpg](images/16_data_diode_building/2_perfboard/2_wiring_preview.jpg)

Marking the perfboard with a pencil makes it much easier to navigate the perfboard's holes.

![3_prepped_parts.jpg](images/16_data_diode_building/2_perfboard/3_prepped_parts.jpg)

---

## 2. Assembly

>[!Tip]
>**Personal safety when assembling**<br/>
>&nbsp;&nbsp;&nbsp;&nbsp;• Use a lead-free perfboard and lead-free solder wire/paste when assembling.<br/>
>&nbsp;&nbsp;&nbsp;&nbsp;• Use a soldering fume extractor or open windows and use fans to ensure good ventilation.

>[!Tip]
>**Tutorial videos**<br>
>&nbsp;&nbsp;&nbsp;&nbsp;• [How to solder through-hole components](https://www.youtube.com/watch?v=DJH7VLGJ4fs)<br/>


### Step 1

Start the assembly by adding the jumper wires that go below the DIP-8 sockets and soldering them.

Pay attention to the orientation of the notches in the sockets: the notches should point in opposite directions to act as a guide for optocoupler orientation later.

Solder
  * The Networked Computer side VCC sharing wire (red) to pin 1 of the upper DIP-8 socket and pin 8 of the lower DIP-8 socket.
  * The Source Computer side GND wire (black) to pin 4 of the lower DIP-8 socket.
  * The Destination Computer side Rx wire to pin 6 of the upper DIP-8 socket.

>[!Important]
>Refer to the circuit diagram above for pin numbering. Note that since the lower DIP-8 socket is upside down, the numbering "path" is also upside down.

![4_assembly_step_1.jpg](images/16_data_diode_building/2_perfboard/4_assembly_step_1.jpg)

### Step 2

Cut three 6-pin connectors from the strip using wire cutters. Before placing the headers, make sure to press the plastic spacer all the way to the corner using the needle-nose pliers.

Solder the right-angle headers to the perfboard using the unused RTS pins. The easiest way to hold the headers in place is to use a third hand to hold them together while you solder them.

Next, solder
  * The Source Computer side GND wire (black) to the GND pin of the Source Computer side header.
  * The Destination Computer side Rx wire to the Rx pin of the Destination Computer side header.

![4_assembly_step_2.jpg](images/16_data_diode_building/2_perfboard/4_assembly_step_2.jpg)

### Step 3

Place the capacitors on both sides of the DIP-8 sockets and solder them to pins 1 and 4 on one side and to pins 5 and 8 on the other side.

![4_assembly_step_3.jpg](images/16_data_diode_building/2_perfboard/4_assembly_step_3.jpg)

### Step 4

Solder the Networked Computer side VCC wire (red) to the VCC pin of the header and pin 1 of the upper DIP-8 socket.

![4_assembly_step_4.jpg](images/16_data_diode_building/2_perfboard/4_assembly_step_4.jpg)

### Step 5

Solder the Networked Computer side GND wire (black) to the
  * GND pin of the Networked Computer header,
  * Pin 4 of the upper DIP-8 socket, and
  * Pin 5 of the lower DIP-8 socket.

![4_assembly_step_5.jpg](images/16_data_diode_building/2_perfboard/4_assembly_step_5.jpg)

### Step 6

Solder the Networked Computer side Tx wire (orange) to the Tx pin of the Networked Computer header and pin 2 of the upper DIP-8 socket.

![4_assembly_step_6.jpg](images/16_data_diode_building/2_perfboard/4_assembly_step_6.jpg)

### Step 7

Solder the Networked Computer side Rx wire (yellow) to the Rx pin of the Networked Computer header and pin 6 of the lower DIP-8 socket.

![4_assembly_step_7.jpg](images/16_data_diode_building/2_perfboard/4_assembly_step_7.jpg)

### Step 8

Solder the Destination Computer side VCC wire (red) to the VCC pin of the Destination Computer header and pin 8 of the upper DIP-8 socket.

![4_assembly_step_8.jpg](images/16_data_diode_building/2_perfboard/4_assembly_step_8.jpg)


### Step 9

Solder the Destination Computer side GND wire (black) to the GND pin of the Destination Computer header and pin 5 of the upper DIP-8 socket.

![4_assembly_step_9.jpg](images/16_data_diode_building/2_perfboard/4_assembly_step_9.jpg)

### Step 10

Solder the Source Computer side VCC wire (red) to the VCC pin of the Source Computer header and pin 1 of the lower DIP-8 socket.

![4_assembly_step_10.jpg](images/16_data_diode_building/2_perfboard/4_assembly_step_10.jpg)

### Step 11

Solder the Source Computer side Tx wire (orange) to the Tx pin of the Source Computer header and pin 2 of the lower DIP-8 socket.

Next, solder the remaining unused DIP-8 socket and header pins to their respective solder pads on the perfboard to add mechanical strength. Ensure these pins are not connected to anything else.

![4_assembly_step_11.jpg](images/16_data_diode_building/2_perfboard/4_assembly_step_11.jpg)

>[!Important]
>At this point, it's a very good idea to use a [multimeter's continuity test functionality](https://www.youtube.com/watch?v=7UktyEIc-n8) to check for (unintended) solder bridges and verify that all connections work and route the headers to the correct DIP-8 pins.

### Step 12

Insert the HCPL-7723 optocouplers into the DIP-8 sockets. Pay attention to the dots on the ICs: they should point outwards.

Connect the USB-to-TTL serial adapters using the pinout shown in the table and image.

| Pin number | Name | Color  | Description                                    |
|------------|------|--------|------------------------------------------------|
| 1          | GND  | Black  | Ground supply pin                              |
| 2          | CTS# | Brown  | Clear to Send control signal (**NOT USED!**)   |
| 3          | VCC  | Red    | +5 V output                                    |
| 4          | TXD  | Orange | Data output                                    |
| 5          | RXD  | Yellow | Data input                                     |
| 6          | RTS# | Green  | Request to Send control signal (**NOT USED!**) |

<sup>The table is freely adapted from the [FTDI reference table 4.1](https://ftdichip.com/wp-content/uploads/2023/07/DS_TTL-232R_CABLES.pdf#page=10).</sup>

![5_ttl_adapters.jpg](images/16_data_diode_building/2_perfboard/5_ttl_adapters.jpg)

>[!Note]
>The CTS/RTS pins are parked only to increase the connector's grip, and they must not be electrically connected to any other components or wires.

### 3. Inspectable tamper barrier (optional)

If you want, you can optionally create an [inspectable tamper barrier](https://media.ccc.de/v/36c3-10690-open_source_is_insufficient_to_solve_trust_problems_in_hardware#t=2848) for your data diode at this point.

### 4. Connect the data diode to the computers

The data diode is now complete. All that's left to do is connect the data diode between the Source, Destination, and Networked Computers.

![6_hardware_layout.png](images/16_data_diode_building/2_perfboard/6_hardware_layout.png)

>[!Tip]
>**Strain relief**<br/>
>Since the serial cables can easily come loose, strongly consider adding strain relief to the cables. E.g., zip-tie the cables to something on the desk so that pulling a USB cable won't disconnect the headers from the data diode.
