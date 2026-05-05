# Breakout - Powerups & Locked Bricks Update 🧱

## Overview
A full Breakout clone built in Lua and LÖVE2D. This project significantly extends the base game by adding multi-ball gameplay, interactive powerups, dynamic player feedback, and special locked obstacles.

## Custom Features
* **Multi-Ball System:** The paddle can now bounce multiple balls simultaneously. The game only triggers a "Game Over" state when the final ball is lost.
* **Powerup Drops:** Hitting random target amounts of bricks spawns falling powerups. 
  * **Standard Powerup:** Spawns two additional balls to help clear the board faster.
  * **Key Powerup:** A rare drop (Skin 10) required to break Locked Bricks.
* **Locked Bricks:** Special grey bricks randomly generated within the level. They cannot be destroyed and simply bounce the ball away unless the player has collected a Key Powerup.
* **Dynamic Paddle Sizing:** 
  * **Grow:** The paddle increases in size if the player scores 1000+ points in a single rally without losing the ball.
  * **Shrink:** Losing a life penalizes the player by shrinking the paddle.
