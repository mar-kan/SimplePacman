/**
 * Manager class that handles the rendering, collection, and collision logic 
 * for all pellets in the maze.
**/
 
class PelletArray {
  ArrayList<Pellet> allPellets;
  int pelletCount = 0;
  
  PelletArray() {
    allPellets = new ArrayList<Pellet>();
    
    // creates pellets array based on maze
    for (int i = 0; i < maze.length; i++) {
      for (int j = 0; j < maze[i].length; j++) {
        if (maze[i][j] == 2 || maze[i][j] == 3) {
          allPellets.add(new Pellet(j, i, maze[i][j] == 3));
          pelletCount++;
        }
      }
    }
  }
  
  void update() {
    /* displays active (not gathered) pellets, handles collision logic, and checks for win */
    
    for (Pellet p : allPellets) {
      if (p.active) {
        p.display();
        
        // pacman - pellet collision
        if (pacman.gridX == p.gx && pacman.gridY == p.gy) {
          p.active = false;
          pelletCount--;
          score += p.isSuper ? 50 : 10;
          
          if (p.isSuper) {
            ghosts.scare();
          }
        }
      }
    }
    
    if (pelletCount == 0)
      isWin = true;
  }
}
