# 🚒 Firefighting and Rescue Route Finder

## 📌 Project Overview

The **Firefighting and Rescue Route Finder** is a Prolog-based project designed to find routes between different locations using search algorithms.

The system helps identify possible routes from a starting location to a destination while considering blocked roads and travel distances.

It implements three search algorithms: **Breadth-First Search (BFS), Depth-First Search (DFS), and A* Search** to find and compare different routes.

## 🛠️ Technologies Used

- Prolog
- SWI-Prolog
- Artificial Intelligence
- Search Algorithms

## ✨ Main Features

1. **Find Route** – Find a route between two selected locations.
2. **Block Road** – Temporarily block a road between two locations.
3. **Unblock Road** – Make a previously blocked road available again.
4. **Show Blocked Roads** – Display all currently blocked roads.
5. **Show Locations** – Display all available locations.
6. **Exit** – Exit the application.

## 🧠 Search Algorithms

### 1. Breadth-First Search (BFS)
- Explores paths level by level.
- Finds a path with the fewest number of roads.
- Displays the selected path and its total distance.

### 2. Depth-First Search (DFS)
- Explores one path deeply before trying another.
- Finds a possible route to the destination.
- Displays the selected path and its total distance.

### 3. A* Search Algorithm
- Uses actual travel distance and heuristic values.
- Calculates the estimated total cost using:

  **f(n) = g(n) + h(n)**

  - g(n) – Actual distance from the starting location.
  - h(n) – Estimated distance from the current location to the destination.
  - f(n) – Estimated total route cost.

## 📍 Available Locations

The system includes the following locations:

- Gampola
- Pilimathalawa
- Peradeniya
- Nugawela
- Kandy
- Katugastota
- Galaha
- Polgolla
- Kundasale
- Teldeniya
- Fire Station

## 🚧 Road Blocking System

The system allows users to block and unblock roads dynamically.

When a road is blocked:
- The system does not use that road when searching for routes.
- Alternative routes are considered.
- The route search algorithms work with the updated road availability.

## 📊 Route Comparison

The system displays the results of all three algorithms:

| Algorithm | Main Purpose |
|---|---|
| BFS | Finds a route with the fewest roads |
| DFS | Finds a route through depth-first exploration |
| A* | Searches using distance cost and heuristic values |

The system finally displays the A* route as the selected safe path, together with its total path cost.

![image alt](https://github.com/Sameera0242/-Firefighting-and-Rescue-Route-Finder-/blob/e9eb3639f8b8269530cfb428b80eed2b9467b2e8/Image1.png)

## 💻 How to Run the Project

1. Install SWI-Prolog.
2. Download or clone this GitHub repository.
3. Open SWI-Prolog.
4. Load the project file:

   ```prolog
   ['COU4303_37.pl'].
   ```

5. Start the application:

   ```prolog
   go.
   ```

6. Select an option from the main menu.

![image alt](https://github.com/Sameera0242/-Firefighting-and-Rescue-Route-Finder-/blob/87eaea7a79fe89341cc50c771ffbeef379cd3e0a/Image.png)

## 🎯 Learning Outcomes

Through this project, I learned:

- Basic Prolog programming.
- Knowledge representation using facts and rules.
- Artificial Intelligence search algorithms.
- Breadth-First Search (BFS).
- Depth-First Search (DFS).
- A* Search Algorithm.
- Dynamic facts in Prolog.
- Route finding and path cost calculation.
- Handling blocked roads and alternative routes.


## 👨‍💻 Author

Developed as an Artificial Intelligence / Prolog academic project.


