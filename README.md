# The GoSports App

## Project Overview
The Sports App is an iOS project built using Swift that allows users to browse various sports, explore leagues, view event details, and save their favorite leagues. The project emphasizes a consistent UI across all screens with properly added constraints to ensure a good UX. 

## Features

### Main Screen (Tabs)
The main screen contains 2 tabs:

* **Sports Tab:** This tab is titled "Sports". It displays all available sports from the sportsdb within a CollectionView. Each row in the CollectionView displays exactly 2 sports with visually pleasing spacing between them. Each item contains the sport's thumbnail and the sport's name. Selecting any sport navigates the user to the Leagues ViewController.
* **Favorite Leagues Tab:** This tab contains the user's favorite leagues, managed using CoreData. The UI matches the Leagues ViewController. If the user is online, clicking a row directs them to the League Details ViewController; if offline, it shows an alert indicating there is no internet connection.

### Leagues ViewController
* This screen is a TableViewController with the title "Leagues".
* Each custom row displays a circular league badge and the league name.
* Clicking on any row directs the user to the League Details ViewController.

### League Details ViewController
* Users can add the current league to their Favorite Leagues using a button in the top right of the screen. 
* **Part 1 - Upcoming Events:** A horizontal CollectionView where each item displays the event name , event date, event time, and team images.
* **Part 2 - Latest Events:** A vertical CollectionView where each item displays the matchup (homeTeam vs. second team), the scores , the date, the time, and team images.
* **Part 3 - Teams:** A horizontal CollectionView displaying circular images of the teams. Clicking a team image directs the user to the TeamDetails ViewController.

### TeamDetails ViewController
* This screen contains the specific details of the selected team.
* The UI is custom-designed and elegant.

---

## Technical Specifications

* **Networking:** All API requests are handled using the Alamofire library. Data is fetched from the SportsDB API via `https://allsportsapi.com/`.
* **Local Storage:** CoreData is used to save and retrieve favorite leagues.
* **Architecture & Quality:** The project implements a Design pattern which is MVP and includes UnitTesting. 
