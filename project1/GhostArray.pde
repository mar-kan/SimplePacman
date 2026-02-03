/**
 * Manager class for the ghost collection.
 * Handles collective rendering, state changes, and collision logic.
**/
 
class GhostArray {
  ArrayList<Ghost> ghosts;
  
  GhostArray() {
    ghosts = new ArrayList<Ghost>();
  }
  
  void add(Ghost ghost) {
    /* adds a ghost to the array */
    
    ghosts.add(ghost);
  }
  
  void update() {
    /* handles movement, rendering, and collisions for all ghosts */
    
    for (Ghost g : ghosts) {
      g.update();
      g.display();
      
      /* ghost-pacman collision */
      if (pacman.gridX == g.gridX && pacman.gridY == g.gridY) {
        if (g.isScared) {
          g.gridX = 9;
          g.gridY = 9;
          g.updatePVector();
          g.isScared = false; 
          g.inStartArea = true;
          score += 200;
        } 
        else {
          isGameOver = true;
        }
      }
    }
  }
  
  void scare() {
    /* activates ghost chase mode - scares all ghosts */
    
    for (Ghost g : ghosts)
      g.scare();
  }
}
