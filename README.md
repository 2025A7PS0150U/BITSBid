# BITSBid – Campus Auction System

BITSBid is a Java desktop application for buying and selling second-hand items through auctions within the BITS Pilani Dubai student community. It is an academic prototype for CS F213 – Object Oriented Programming, designed to run locally on one computer with multiple student accounts.

## Features

- Student registration, login and logout
- Auction creation with optional item photographs
- Browse, search, category filtering and sorting
- Bid validation, countdown and automatic winner selection
- My Bids, My Listings and completed auction history
- Persistent embedded database and text history export

## Requirements

- Java JDK 17 or newer
- Graphical desktop (or working X11 forwarding for a remote MobaXterm session)
- A writable project folder

Java Swing is used for the interface and HSQLDB through JDBC for persistent storage. The database driver and its license are included in `lib/`; no separate database server or Maven installation is required.

## Run the demo on Windows 11

1. Install Java 17 or newer. Download or clone the repository to a writable folder.
2. Open that folder and double-click **demo.bat**. The embedded database and driver are included. Sample listings are added when the database has no students.
3. Sign in as buyer **2025A7PS0002U** or seller **2025A7PS0001U**, using **demo123** for either password. Use **Register** to create another account.
4. Use **run.bat** for ordinary launches. With a JDK on PATH, **build.bat** rebuilds the JAR and **test.bat** runs the backend checks.

Linux/macOS with a graphical desktop: run `sh run.sh --demo`. Use `sh build.sh` and `sh test.sh` with a JDK. Store the JAR next to the lib folder. Auction data and photos are stored in data, relative to the launch folder. To continue a previous BITSBid demo, close the old program and copy its whole data folder into the extracted project before starting it.

## Project structure

```text
src/bitsbid/        Java application source (25 files)
lib/               HSQLDB JDBC driver and license
tests/             Automated test suite
BITSBid.jar        Runnable application
manifest.mf        JAR entry point and class path
build.bat/.sh      Compilation scripts
run.bat/.sh        Launch scripts
demo.bat           Windows demo launcher
test.bat/.sh       Test scripts
```

## How to read the window code

Start with AuctionWindow. Its job is to show LoginPanel, switch to Dashboard after login and shut down cleanly. For a single bid, trace Dashboard.bid → AuctionManager.placeBid → Auction.validateBid → Database.insertBid. Once saved, the dashboard refreshes the price, selected listing and history.

Dashboard uses a Swing Timer every second. BrowseFilters supplies the search settings. AuctionSearch identifies the matching auctions. The dashboard replaces the list model when its contents or order change. AuctionDetails updates a separate countdown label, so ordinary clock ticks leave the scrollable description and bid history in place.

## Lecture connections

- **L13–14, collections.** Auction keeps bids in an ArrayList. AuctionSearch collects matching auctions in another list.
- **L17–19, inheritance, abstraction and interfaces.** Book, ElectronicItem and OtherItem extend Item. Auction implements Biddable. Read these first for the project's domain-level OOP.
- **L20, comparison.** AuctionSearch sorts by price or end time using a Comparator. The method-reference syntax passes a getter to the comparator.
- **L22–24, exceptions.** Auction throws InvalidBidException when a bid breaks a rule. The GUI catches the error and displays the reason.
- **L27–29, events and Swing.** A button listener calls one action. Panels use BorderLayout, FlowLayout and GridLayout. A lambda such as e -> bid() is a short listener that calls bid when the button fires.
- **Additional APIs.** JDBC and HSQLDB provide persistence. Passwords uses the Java cryptography API. FilesUtil handles file export and photos. The Swing Timer schedules UI callbacks on the event thread.

## Demonstrate the complete flow

1. As the demo buyer, search for calculator, select Electronics, and bid AED 40.00. The seeded highest bid is AED 35.00. An equal follow-up bid should fail. Check My Bids.
2. As seller, create a one-minute book auction with a starting price of AED 10.00, condition, author and optional photo. Find it in My Listings.
3. As buyer, select the new book and bid AED 10.00. Read the bid history while the countdown runs. Try the category filter and both sort choices.
4. After expiry, check History. A listing with bids is Sold and displays its winner. A listing that expires without bids is Unsold and appears in its seller's History.
5. Export history, open the text file, and restart the app. The saved accounts, listings, bids and photos remain available.

The prototype runs on one computer. Registration checks the student ID format. The deadline uses the computer clock. The original sample listings eventually expire; use Create auction for fresh listings.

## Data privacy

The demo uses fictional student accounts. Local runtime data and uploaded photographs are excluded from Git via `.gitignore`. Do not commit real student records or passwords.
