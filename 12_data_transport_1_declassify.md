# Declassifying files

`Read time: <3 minutes`


In TFC, declassifying files means exporting files in a way that reduces their security rating. In practice, this means exporting plaintext files as plaintext from the Source Computer to the Networked Computer.

### Why would I want to export anything in plaintext?

If you use TFC only for chatting, you probably wouldn't. But suppose a journalist who wants to upload data confidentially to the office only has a single camera. That camera will have to exist in the Source Computer's security domain, i.e., it should never be connected to the Networked Computer, as that could carry malware to the Source Computer and destroy TFC's endpoint security.

But it might be the case that the journalist has taken many photos that they do not intend to protect with TFC. This feature allows the journalist to export all images from the camera directly to the Source Computer and then use TFC to export the non-sensitive photos to the Networked Computer to be sent over less secure tools. Only the most sensitive images may need to be sent over TFC.


>[!Caution]
>Double-check that you're not exporting a sensitive photo, a TFC database, or anything you do not want your adversary to have access to.


## How to use

In this example, Alice (a journalist) exports a file (a non-sensitive photo from crisis zone) to her Destination Computer.


## 1. Alice starts the export

Alice starts the export by clicking <kbd>Declassify</kbd> in the <kbd>≡</kbd> menu.

![0_alice_presses_declassify.jpg](images/12_data_transport/1_declassify/0_alice_presses_declassify.jpg)

## 2. Alice authenticates the action

If necessary, Alice enters her master password and clicks the <kbd>Authenticate</kbd> button.

![1_alice_authenticates.jpg](images/12_data_transport/1_declassify/1_alice_authenticates.jpg)

## 3. Alice selects the file to declassify

Alice uses the **Select file to declassify** file picker to select the file she wants to export.

![2_alice_selects_file_to_declassify.jpg](images/12_data_transport/1_declassify/2_alice_selects_file_to_declassify.jpg)
<sup>Image credit: [UN Women Asia and the Pacific](https://www.flickr.com/photos/unwomenasiapacific/53407056050/in/photostream/), used under [CC BY-NC-ND 2.0](https://creativecommons.org/licenses/by-nc-nd/2.0/deed.en).</sup>

## 4. Alice confirms the action

Alice reads the export warning and clicks the <kbd>Yes</kbd> button to confirm she wants to export the file.

![3_alice_confirms_declassify.jpg](images/12_data_transport/1_declassify/3_alice_confirms_declassify.jpg)

## 5. Networked Computer displays the directory

Once the file has been received, the Relay Program opens the directory where the file was exported in the default file manager.

![4_networked_computer_shows_save_dir.jpg](images/12_data_transport/1_declassify/4_networked_computer_shows_save_dir.jpg)

This completes the file export.
