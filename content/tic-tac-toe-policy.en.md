**tictoktoe** (`com.sopa.tictoktoe`) is a tic-tac-toe game for children aged 6 and older. You can play against a bot or against another person online. This policy describes the data the app actually handles, so parents and players can see what is stored.

## Data on your device

The following stay on the device and are not uploaded when you only play the bot:

- **Player id**: a random identifier created once and stored with DataStore. It identifies you in an online match. It is not an account and is not tied to your real name, email, or phone number.
- **Display name**: a name you type, up to 20 characters. Use a nickname, not a real name.
- **Language**: your choice of Tiếng Việt, English, 한국어, 日本語, or 中文, stored in the app’s preferences.

Android backup is enabled. Google may include the items above in your Google account backup, according to your device backup settings. Clearing app data or uninstalling the app removes the on-device copy.

Bot games run entirely on the device. Moves and results from those games are not sent to a server.

## Data when you play online

Creating a room, joining a room, or using quick match connects to Firebase Realtime Database (region `asia-southeast1`, project `tictoktoe-340ca`) and sends:

- your player id and display name;
- the room code, board, turn, result, and whether a player has left;
- for quick match: your display name and the time you joined the queue.

The other player in the room can see your display name and the moves. The app does not require sign-in and does not collect email, phone number, contacts, location, photos, or advertising data.

Firebase (Google) processes the database connection, including technical data such as IP address, under the [Firebase and Google privacy terms](https://firebase.google.com/support/privacy).

A waiting room is deleted when its creator cancels. Queue and matchmaking inbox entries are removed when a match is found or when you cancel. A live room is deleted after both players leave. If a match is abandoned, its room data can remain on the server until it is deleted.

## What we do not do

The app does not sell data. It has no ads, no analytics SDK, and no crash-reporting SDK, and it does not use data to build advertising profiles.

## Children

tictoktoe is for children aged 6 and older, including children under 13. The app has no ads and does not collect email, phone number, contacts, location, or photos.

Bot games stay on the device. Online play sends a nickname, a random player id, and the match state to Firebase so the app can match players and keep the board in sync. The other player in the room can see the nickname and the moves. Parents should tell children to use a nickname, not their real name.

To remove on-device data, clear the app’s data or uninstall it. To ask for leftover online match data to be deleted from the server, use the contact address at the end of this policy.

## Changes

If the app’s data practices change, this policy will be updated and the effective date at the top will change with it.

## Contact

[code.with.dobby@gmail.com](mailto:code.with.dobby@gmail.com)
