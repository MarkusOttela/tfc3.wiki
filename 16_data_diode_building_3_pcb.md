# The PCB data diode

![data_diode_pcb.jpg](images/shared/data_diode_pcb.jpg)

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

| PCS | Item                           | Notes                                                                     |
|-----|--------------------------------|---------------------------------------------------------------------------|
| 1   | Needle-nose pliers             | Fingers can be used in a pinch                                            |
| 1   | Flush cutters                  | Scissors can be used in a pinch                                           |
| 1   | Wire stripper                  | Scissors can be used in a pinch                                           |
| 1   | Soldering iron                 | A basic soldering station is highly recommended                           |
| 1   | Roll of lead-free solder wire  |                                                                           |
| 1   | Fume extractor                 | A desk fan and good ventilation can be used in a pinch                    |
| 1   | Multimeter                     | Highly recommended for checking for solder bridges and testing continuity |
| 1   | Solder wick                    | Optional                                                                  |
| 1   | "Third hand" PCB holder        | Optional                                                                  |
|     | **3D-printed case (optional)** |                                                                           |
| 1   | Insert installation tool       | Optional: A fully inserted screw also works                               |
| 1   | 3D printer (optional)          | A second nozzle for breakaway material is required.                       |


## Required parts

| PCS | Item                                                                                                                                      | Recommended component                                                                                                                                                                                                                                                                                                                                                                                       | Notes                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
|-----|-------------------------------------------------------------------------------------------------------------------------------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| 1   | Data diode 2.0 PCB                                                                                                                        | PCBs can be ordered by uploading the [Gerber file](files/gerbers_data_diode_2_0.zip) to <br/> • [OSH Park (USA)](https://oshpark.com/), <br/> • [AISLER (Europe)](https://aisler.net/en),<br/> • [JLCPCB (China)](https://jlcpcb.com/), or<br/> • [PCBWay (China)](https://www.pcbway.com/QuickOrderOnline.aspx).                                                                                           | **Direct order links:**<br/>[![Order from OSH Park](https://img.shields.io/badge/Order_from_-OSH_Park_-6b098c)](https://oshpark.com/shared_projects/jvwnm2tW) <br/>[![Order from AISLER](https://img.shields.io/badge/Order_from_-AISLER_-ff8000)](https://aisler.net/p/VKINLLNR) <br>[![Order from PCBWay](https://img.shields.io/badge/Order_from_-PCBWay_-19882f)](https://www.pcbway.com/project/shareproject/Tinfoil_Chat_Data_Diode_2_0_81eb2f94.html) |
| 1   | 1×40 right-angle breakaway male pin header strip (0.1" / 2.54 mm pitch)                                                                   | [Samtec TSW-140-16-T-S-RA](https://www.google.com/search?q=TSW-140-16-T-S-RA+%28Mouser+OR+DigiKey+OR+Farnell+OR+Newark+OR+Element14+OR+%22RS+Components%22+OR+TME+OR+Arrow+OR+Avnet+OR+LCSC%29) (8.13 mm post, 5.08 mm tail)                                                                                                                                                                                | Cut three 6-pin headers.                                                                                                                                                                                                                                                                                                                                                                                                                                     |
| 4   | 0.01–0.1 µF, 50 V, X7R, non-polarized multilayer ceramic capacitor (MLCC). Can be either 0603 SMD **or** through-hole.                    | SMD: [C1608X7R1H104K080AA](https://www.google.com/search?q=C1608X7R1H104K080AA+%28Mouser+OR+DigiKey+OR+Farnell+OR+Newark+OR+Element14+OR+%22RS+Components%22+OR+TME+OR+Arrow+OR+Avnet+OR+LCSC%29), or <br/>Through-hole: [C322C104K5R5TA](https://www.google.com/search?q=C322C104K5R5TA+%28Mouser+OR+DigiKey+OR+Farnell+OR+Newark+OR+Element14+OR+%22RS+Components%22+OR+TME+OR+Arrow+OR+Avnet+OR+LCSC%29) | An SMD capacitor performs better since it minimizes [parasitic inductance](https://www.powerelectronictips.com/how-do-parasitic-inductances-affect-switching-performance/), but it requires specialized tools. Thus, **SMD is not recommended for novices**.                                                                                                                                                                                                 |
| 2   | DIP-8 socket                                                                                                                              | [110-43-308-41-001000](https://www.google.com/search?q=110-43-308-41-001000+%28Mouser+OR+DigiKey+OR+Farnell+OR+Newark+OR+Element14+OR+%22RS+Components%22+OR+TME+OR+Arrow+OR+Avnet+OR+LCSC%29)                                                                                                                                                                                                              |                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| 2   | [HCPL-7723 optocoupler](https://www.broadcom.com/products/optocouplers/industrial-plastic/digital-optocouplers/high-speed-cmos/hcpl-7723) | [HCPL-7723-000E](https://www.google.com/search?q=HCPL-7723-000E+%28Mouser+OR+DigiKey+OR+Farnell+OR+Newark+OR+Element14+OR+%22RS+Components%22+OR+TME+OR+Arrow+OR+Avnet+OR+LCSC%29)                                                                                                                                                                                                                          | [RoHS](https://en.wikipedia.org/wiki/RoHS)-compliant version                                                                                                                                                                                                                                                                                                                                                                                                 |
| 3   | USB-to-TTL adapter                                                                                                                        | [Delock (USB-A)](https://www.delock.com/produkt/83784/merkmale.html?g=3TTL_1_2),<br/> [Waveshare (USB-A)](https://www.waveshare.com/product/usb-to-ttl-c.htm),<br/> [SparkFun (USB-A)](https://www.sparkfun.com/usb-to-ttl-serial-cable-5v-vcc.html),<br/> [FTDI (USB-A)](https://ftdichip.com/products/ttl-232r-5v/), or<br/> [FTDI (USB-C)](https://www.adafruit.com/product/4364)                        |                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
|     | **3D-printed case (optional)**                                                                                                            |                                                                                                                                                                                                                                                                                                                                                                                                             |                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| 8   | M3 thread insert                                                                                                                          | [FFVRVSS M3×8×4.2 heat-set inserts](https://www.amazon.com/FFVRVSS-M2-M2-5-Threaded-Inserts/dp/B0H1VC359G/146-6240031-3079401)                                                                                                                                                                                                                                                                              | Smallest set available                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| 8   | M3×5 hex socket screw                                                                                                                     | [M3 socket screws](https://www.amazon.com/Fgruh-750PCS-Assortment-Washers-Assorted/dp/B0FGV5FCBN/146-6240031-3079401)                                                                                                                                                                                                                                                                                       | Brick-and-mortar stores might sell them by the piece, but buying a set online is generally money better spent.                                                                                                                                                                                                                                                                                                                                               |
| 1   | Header jumper (optional, for [bypassing the Networked Computer during local key exchange](2_local_key_1_setup.md#tx-rx-bridging-method-)) | [Samtec SNT-100-BK-T](https://www.google.com/search?q=SNT-100-BK-T+%28Mouser+OR+DigiKey+OR+Farnell+OR+Newark+OR+Element14+OR+%22RS+Components%22+OR+TME+OR+Arrow+OR+Avnet+OR+LCSC%29)                                                                                                                                                                                                                       |                                                                                                                                                                                                                                                                                                                                                                                                                                                              |

![0_required_parts.jpg](images/16_data_diode_building/3_pcb/0_required_parts.jpg)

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


## Ordering the data diode PCB(A)

>[!Warning]
>The functionality of integrated circuits (ICs), such as optocouplers and UART chips in the USB-to-TTL serial cables, is hard to audit. Thus, to avoid [supply chain attacks / shipment interdiction by nation-states](https://arstechnica.com/tech-policy/2014/05/photos-of-an-nsa-upgrade-factory-show-cisco-router-getting-implant/), you should favor brick-and-mortar stores over ordering the components online. The main board is safe to order with SMT capacitors, headers, and DIP-8 sockets preinstalled.
>
>Users with a relaxed threat model can order the fully assembled version.

>[!Warning]
>When ordering the PCB for self-assembly, strongly consider selecting lead-free HASL (or another RoHS-compliant finish such as ENIG) despite its higher cost. [There is no safe threshold for lead exposure](https://pubmed.ncbi.nlm.nih.gov/27837574/).

To order the data diode PCB, you can either

click one of these links to order the PCB:<br/>
&nbsp;&nbsp;&nbsp;&nbsp;[![Order from OSH Park](https://img.shields.io/badge/Order_from_-OSH_Park_-6b098c)](https://oshpark.com/shared_projects/jvwnm2tW)<br/>
&nbsp;&nbsp;&nbsp;&nbsp;[![Order from AISLER](https://img.shields.io/badge/Order_from_-AISLER_-ff8000)](https://aisler.net/p/VKINLLNR)<br/>
&nbsp;&nbsp;&nbsp;&nbsp;[![Order from PCBWay](https://img.shields.io/badge/Order_from_-PCBWay_-19882f)](https://www.pcbway.com/project/shareproject/Tinfoil_Chat_Data_Diode_2_0_81eb2f94.html)

or download the [Gerber file](files/gerbers_data_diode_2_0.zip) and upload it to<br/>
&nbsp;&nbsp;&nbsp;&nbsp;• [OSH Park (USA)](https://oshpark.com/), <br/>
&nbsp;&nbsp;&nbsp;&nbsp;• [AISLER (Europe)](https://aisler.net/en),<br/>
&nbsp;&nbsp;&nbsp;&nbsp;• [JLCPCB (China)](https://jlcpcb.com/), or<br/>
&nbsp;&nbsp;&nbsp;&nbsp;• [PCBWay (China)](https://www.pcbway.com/QuickOrderOnline.aspx).

---

## The circuit diagram

The circuit diagram shows how the components connect to one another.

![1_circuit_diagram_main_board.png](images/16_data_diode_building/3_pcb/1_circuit_diagram_main_board.png)

<sup>The circuit design is based on the [USB-TTL-USB Data Diode (version 16.10.a) by someone using the pseudonym Sancho_P](https://imgur.com/a/5Cv19). The design is modified and used under the [GNU FDL v1.3](https://www.gnu.org/licenses/fdl-1.3.html).</sup>


---

## PCB routing

The PCB routing schematic shows the traces and isolation between the SRC, NET, and DST zones.

![2_routing.png](images/16_data_diode_building/3_pcb/2_routing.png)

<sup>The PCB was designed by someone using the pseudonym cxcorp. The design inherits from Sancho_P's work and is thus modified and used under the [GNU FDL v1.3](https://www.gnu.org/licenses/fdl-1.3.html). Rendering courtesy of [OSH Park](https://oshpark.com/), used with written permission.</sup>

---

## The PCB

The PCB rendering shows the solder pads for the components. Note that the capacitor pads support both through-hole and surface-mount capacitors, and you can choose which ones to use.

![3_pcb.png](images/16_data_diode_building/3_pcb/3_pcb.png)

<sup>Rendering courtesy of [OSH Park](https://oshpark.com/), used with written permission.</sup>

---

## The case

The data diode has a 3D-printable case. Printing with a 0.2 mm nozzle takes approximately 3 hours. The PCB and lid are intended to be secured with screws that go into standard heat-set M3 brass thread inserts. You should enable automatic supports and use breakaway material from a secondary extruder to ensure the screw-hole recesses print with the correct dimensions.

You can download the STL file for printing the case [here](files/data_diode_2_0_case.stl).

---

# Assembly

>[!Tip]
>**Personal safety when assembling**<br/>
>&nbsp;&nbsp;&nbsp;&nbsp;• Use a lead-free PCB and lead-free solder wire/paste when assembling.<br/>
>&nbsp;&nbsp;&nbsp;&nbsp;• Use a soldering fume extractor or open windows and use fans to ensure good ventilation.

>[!Tip]
>**Tutorial videos**<br>
>&nbsp;&nbsp;&nbsp;&nbsp;• [How to solder through-hole components](https://www.youtube.com/watch?v=DJH7VLGJ4fs)<br/>
>&nbsp;&nbsp;&nbsp;&nbsp;• [How to solder surface-mount components](https://www.youtube.com/watch?v=b9FC9fAlfQE)<br/>
>&nbsp;&nbsp;&nbsp;&nbsp;• [How to install brass thread inserts](https://www.youtube.com/watch?v=KC1LLU54DKU)


### Step 1 - right-angle headers

To make soldering against the table as easy as possible, we start with the lowest-profile components, the right-angle male headers.

Cut three 6-pin connectors from the strip using wire cutters and install them in positions J1, J2, and J3 so that the pin headers face outwards. Before placing the headers, make sure to press the plastic spacer all the way to the corner using the needle-nose pliers.


>[!Warning]
>Ensure that the side of the header's plastic spacer rests against the PCB, not the part where there are perforations.
>
>If you accidentally solder it the wrong way around, the pins will be too high for the case, and you'll have to file the hole in the case to make it taller.

![4_assembly_step_1.png](images/16_data_diode_building/3_pcb/4_assembly_step_1.png)


### Step 2 - DIP-8 sockets

The next components are the DIP-8 sockets. Pay attention to the sockets' notches. They should point outwards, i.e., match the notches on the PCB silkscreen.

![4_assembly_step_2.png](images/16_data_diode_building/3_pcb/4_assembly_step_2.png)


### Step 3 - capacitors

Next, solder the capacitors to positions C1..C4 on the board. You can use either through-hole capacitors or the SMT ones, **not both**. The through-hole capacitors are much easier to install, but SMT capacitors perform slightly better, so use those if you have the necessary tools and experience to install them.

![4_assembly_step_3.png](images/16_data_diode_building/3_pcb/4_assembly_step_3.png)

>[!Important]
>At this point, it's a very good idea to use a [multimeter's continuity test functionality](https://www.youtube.com/watch?v=7UktyEIc-n8) to check for (unintended) solder bridges and verify that all connections work.

### Step 4 - the case

Use a soldering iron to install the thread inserts in the PCB standoffs and the screw bosses of the lid. You can either use a dedicated installation tool or screw an M3×5 screw all the way in and push the soldering iron into its socket. Once the insert is all the way in, ensure the insert is straight and allow it to cool before unscrewing the screw.

Next, use a 3 mm hex key or a small flat-head screwdriver to push out the breakaway plugs.

![4_assembly_step_4.png](images/16_data_diode_building/3_pcb/4_assembly_step_4.png)


### Step 5 - finishing touches

Insert the optocouplers into the DIP-8 sockets. Pay attention to the orientation marks on the optocouplers. They should point away from each other when installed.

Screw the PCB into the case and attach the serial adapter cables' connectors to the data diode's male headers.

>[!Caution]
>
>If the adapter uses single-pin connectors, as in the example below, plugging the cable into the wrong pins can damage the optocoupler or the serial adapter. Always double-check the connections if they accidentally come loose. It's a good idea to mark the pinouts on labeling/cover-up tape that you add to the data diode's case. Even with serial adapters with a fixed 6-pin connector, you should mark which end is GND (black wire).

Finally, close the lid with the four screws.

![4_assembly_step_5.png](images/16_data_diode_building/3_pcb/4_assembly_step_5.png)


### Step 6 - connect the data diode to the computers

The data diode is now complete. Connect the data diode between the Source, Destination, and Networked Computers.

![5_pcb_dd_layout.png](images/16_data_diode_building/3_pcb/5_pcb_dd_layout.png)

>[!Tip]
>**Strain relief**<br/>
>Since the serial cables can easily come loose, strongly consider adding strain relief to the cables. E.g., zip-tie the cables to something on the desk so that pulling a USB cable won't disconnect the connectors from the data diode.
