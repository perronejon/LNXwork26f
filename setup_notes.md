# Linux workshop - Setup
## Preface

We will be using Virtual Box / Debian for this workshop
These are the steps used to create the Virtual Machine

## Installation
1. Localizaiton:
    - Language: English
    - Location: US
2. Network:
    - Hostname: Leave as "debian"
    - Domain name: Do not enter anything
3. Users and Passwords:
    - !! Skip root password setup !!
        - Can ask later on why we did this
    - Full Name:     can skip or fill whatever you want
    - Username: fill whatever you want
    - Password: fill whatever you want
    - Choose current TZ (Eastern)
4. Partition Disks
    - Guided - Use entire disk
    - All files in one partition
    - Finish partitioning and write changes to disk
        - choose Yes
5. Wait for system to finish installing
6. Configure package manager
    - Select no for extra installation media
    - Use network mirror if possible
        - Mirror country: United States
        - Archive mirror: deb.debian.org
        - Leave proxy blank
    - Select no in popularty contest / package usage survey
7. Software selection
    - Uncheck everything **except** standard system utilities and SSH server

