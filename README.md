# htb-machines-tracker
Is a console-based Bash script that downloads the JavaScript file from a target webpage, stores it locally, and allows filtering based on predefined options. The script can detect changes on the source page by comparing file hashes, and the local copy can be manually updated using the `-u` parameter when a new version is detected.

## Features:
- Download JavaScript files from a webpage
- Maintain a local database for filtering options
- Detect changes on the source page via hash comparison
- Manually update the local file with the `-u` parameter
- Filter results using predefined parameters
- Combine multiple parameters for more precise and flexible filtering
- Fully manageable via console

## Parameters
- -u → Download or update required files
- -m → Search by machine name
- -i → Search by IP address
- -d → Search by machine difficulty
- -o → Search by operating system
- -s → Search by skill
- -y → Get machine resolution link
- -h → Show help panel

## How to Use

- First, download or update the required JavaScript file:
- ./htbmachines.sh -u
- This will download the bundle.js file and create your local database.

- After that, you can combine other parameters to filter HTB machines according to your needs.
- Example:
- ./htbmachines.sh -o Linux -d Insane

## Note
- Currently, all output messages are in Spanish. An English version is planned. Contributions welcome!


