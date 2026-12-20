# The breadboard data diode

![6_serial_cables.jpg](images/16_data_diode_building/1_breadboard/6_serial_cables.jpg)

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


## Jump wiring and tools

You can either use ready-made jump wiring or create your own.

### Ready-made kits

If you don't have the necessary tools and/or you don't want to craft your own, you can buy ready-made [kits](https://www.amazon.com/s?k=jumper+wire+kit+U+shape) for the jumper wires. Note that the colors of the wires of the lengths used in this guide may differ.

### Self-made wires

Measuring and cutting the jumper wires takes a surprisingly long time, so reserve time for it. Use [this](https://www.youtube.com/watch?v=ver-Av8vr1Q) guide if necessary. See the table below for the necessary tools for making your own wires.

| PCS | Item               | Notes                           |
|-----|--------------------|---------------------------------|
| 1   | Needle-nose pliers | Fingers can be used in a pinch  |
| 1   | Flush cutters      | Scissors can be used in a pinch |
| 1   | Wire stripper      | Scissors can be used in a pinch |


## Required parts

| PCS | Item                                                                                                                                      | Recommended component                                                                                                                                                                                                                                                                                                                                                                | Notes                                                   |
|-----|-------------------------------------------------------------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|---------------------------------------------------------|
| 1   | Breadboard (0.1" / 2.54 mm pitch)                                                                                                         | [WWZMDiB Mini breadboard](https://www.amazon.com/WWZMDiB-SYB-170-Breadboard-Plates-Multicolored/dp/B09YXQJMTG)                                                                                                                                                                                                                                                                       | Any breadboard will do, but mini versions are preferred |
| 1   | 1×40 right-angle breakaway male pin header strip (0.1" / 2.54 mm pitch)                                                                   | [Samtec TSW-140-16-T-S-RA](https://www.google.com/search?q=TSW-140-16-T-S-RA+%28Mouser+OR+DigiKey+OR+Farnell+OR+Newark+OR+Element14+OR+%22RS+Components%22+OR+TME+OR+Arrow+OR+Avnet+OR+LCSC%29) (8.13 mm post, 5.08 mm tail)                                                                                                                                                         | Cut four 7-pin headers.                                 |
| 2   | [HCPL-7723 optocoupler](https://www.broadcom.com/products/optocouplers/industrial-plastic/digital-optocouplers/high-speed-cmos/hcpl-7723) | [HCPL-7723-000E](https://www.google.com/search?q=HCPL-7723-000E+%28Mouser+OR+DigiKey+OR+Farnell+OR+Newark+OR+Element14+OR+%22RS+Components%22+OR+TME+OR+Arrow+OR+Avnet+OR+LCSC%29)                                                                                                                                                                                                   |                                                         |
| 4   | 0.01–0.1 µF, 50 V, X7R, non-polarized multilayer ceramic capacitor (MLCC)                                                                 | [C315C104K5R5TA](https://www.google.com/search?q=C315C104K5R5TA+%28Mouser+OR+DigiKey+OR+Farnell+OR+Newark+OR+Element14+OR+%22RS+Components%22+OR+TME+OR+Arrow+OR+Avnet+OR+LCSC%29)                                                                                                                                                                                                   |                                                         |
| 2   | Solid-core hookup wire (red and black)                                                                                                    | [Any jumper wire kit](https://www.amazon.com/s?k=jumper+wire+kit+U+shape)                                                                                                                                                                                                                                                                                                            | You can also make your own                              |
| 3   | USB-to-TTL adapter                                                                                                                        | [Delock (USB-A)](https://www.delock.com/produkt/83784/merkmale.html?g=3TTL_1_2),<br/> [Waveshare (USB-A)](https://www.waveshare.com/product/usb-to-ttl-c.htm),<br/> [SparkFun (USB-A)](https://www.sparkfun.com/usb-to-ttl-serial-cable-5v-vcc.html),<br/> [FTDI (USB-A)](https://ftdichip.com/products/ttl-232r-5v/), or<br/> [FTDI (USB-C)](https://www.adafruit.com/product/4364) |                                                         |

![0_required_parts.png](images/16_data_diode_building/1_breadboard/0_required_parts.png)

>[!Important]
>**Selecting the USB-to-TTL serial cable**
>
>The cable **MUST**
>  * Have separate pin connectors.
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
>The data diode header's pinout matches the [FTDI-232R reference pinout](https://ftdichip.com/wp-content/uploads/2023/07/DS_TTL-232R_CABLES.pdf#page=10), but your TTL adapter's manufacturer might not respect that order. Always check the documentation before purchasing a multi-pin connector.

## Ordering

>[!Caution]
>The functionality of integrated circuits (ICs), such as optocouplers and UART chips in the USB-to-TTL serial cables, is hard to audit. Thus, to avoid [supply chain attacks / shipment interdiction by nation states](https://arstechnica.com/tech-policy/2014/05/photos-of-an-nsa-upgrade-factory-show-cisco-router-getting-implant/), you should favor brick-and-mortar stores over ordering the components online.


## The circuit diagram

The circuit diagram for the data diode is as follows:

![data_diode_circuit_diagram.png](images/shared/data_diode_circuit_diagram.png)

<sup>The circuit design is based on the [USB-TTL-USB Data Diode (version 16.10.a) by someone using the pseudonym Sancho_P](https://imgur.com/a/5Cv19). The design is modified and used under the [GNU FDL v1.3](https://www.gnu.org/licenses/fdl-1.3.html).</sup>

# Building

>[!Note]
>**Internal wiring of the breadboard**<br/>
>* The breadboard has a left and a right side. On each side, there are 5 columns and 17 rows.
>* On each side, all pins of each row are connected to one another, but no row connects to another row without a jumper wire or component.


### 1. Place optocouplers

Start the assembly of the data diode by placing the optocouplers on the breadboard as depicted. Notice that the orientation marks of the optocouplers (highlighted with blue circles) point in opposite directions.

![1_optocoupler_orientation.png](images/16_data_diode_building/1_breadboard/1_optocoupler_orientation.png)


---

### 2. Place headers

Cut four 7-pin pieces of the header with the flush cutters. Before placing the headers, make sure to press the plastic spacer all the way to the corner using the needle-nose pliers.

![2_headers.jpg](images/16_data_diode_building/1_breadboard/2_headers.jpg)

---

### 3. Add jump wiring

Add jumper wires to connect the Networked Computer side's
  * VCC (power) pins of both optocouplers with a red wire, and
  * GND (ground) pins of both optocouplers with a black wire.

![3_jump_wiring.jpg](images/16_data_diode_building/1_breadboard/3_jump_wiring.jpg)


### 4. Install capacitors

Ensure the spacing between the capacitor leads is three pin pitches. Use needle-nose pliers to bend the leads if necessary.

![4_proper_capacitor_lead_width.png](images/16_data_diode_building/1_breadboard/4_proper_capacitor_lead_width.png)

Place the capacitors on each side of both optocouplers.

![5_capacitors.jpg](images/16_data_diode_building/1_breadboard/5_capacitors.jpg)


### 5. Attach serial adapter cables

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

![6_serial_cables.jpg](images/16_data_diode_building/1_breadboard/6_serial_cables.jpg)

>[!Note]
>The CTS/RTS pins are parked only to increase the connector's grip, and each must be parked in a row where no other components or wires terminate.

>[!Important]
>**Triple-check the connections before proceeding to the next steps!**
>  1. Optocoupler orientation (dots facing away from each other).
>  2. The jumper wires for VCC and GND.
>  3. The capacitor locations.
>  4. The USB-to-TTL serial cables' pins.

### 6. Inspectable tamper barrier (optional)

If you want, you can optionally create an [inspectable tamper barrier](https://media.ccc.de/v/36c3-10690-open_source_is_insufficient_to_solve_trust_problems_in_hardware#t=2848) for your data diode at this point.

>[!Note]
>Covering the breadboard with epoxy resin or adding glitter nail polish can prevent / help detect tampering. However, if your threat model requires you to be able to deny using a data diode, being able to dismantle the assembly into pieces that can be mixed with other inconspicuous electrical components may be a more useful OPSEC property. It also doesn't hurt to have a separate excuse for owning, e.g., optocouplers (mains-voltage home automation) and USB-to-TTL cables (Raspberry Pi serial console, debugging, microcontroller programming, etc.).


---

### 7. Connect the data diode to the computers

The data diode is now complete. All that's left to do is connect the data diode between the Source, Destination, and Networked Computers.

![Hardware layout](images/16_data_diode_building/1_breadboard/8_hardware_layout.png)

>[!Tip]
>**Strain relief**<br/>
>Since the serial cables can easily come loose, strongly consider adding strain relief to the cables. E.g., zip-tie the cables to something on the desk so that pulling a USB cable won't disconnect the headers from the data diode.
