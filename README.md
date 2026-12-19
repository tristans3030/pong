# Pong

A Pong game made with Godot as part of the 20 Games Challenge.

Play against the computer or another player on the same keyboard. Keep the
ball in play and score by getting it past your opponent's paddle. The first
player to reach 10 points wins.

## Controls

| Action | Key |
| --- | --- |
| Player 1: move up / down | W / S |
| Player 2: move up / down | Up / Down arrow |
| Open or close pause menu | Escape |

Choose one-player or two-player mode from the main menu. In one-player mode,
the computer controls Player 2.

## Running/Editing the Source Code

1. Install [Godot 4.6](https://godotengine.org/).
2. Clone this repository or download the zip file.
2. Open the Godot Project Manager and import this repository's `project.godot`.
3. Open the project and press **F5** to run it.

## Running the HTML release offline

1. Install Python 3 and download and extract the HTML release.
2. Open a terminal in the extracted folder containing the HTML file and run:

   ```sh
   python -m http.server 8000 --bind 127.0.0.1
   ```

3. Open [http://localhost:8000](http://localhost:8000) in a browser. If the
   game doesn't open automatically, select its HTML file from the directory
   listing.
4. Press **Ctrl+C** in the terminal to stop the server.

If the export uses Godot's web threading support, it requires cross-origin
isolation headers, which Python's built-in server does not provide.

## Playing the game on the browser

1. Open the Github Pages link shown on the About section.

## License

See [LICENSE](LICENSE).
