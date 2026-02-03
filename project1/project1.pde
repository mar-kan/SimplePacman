int[][] maze = {
  {1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1},
  {1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1},
  {1, 3, 1, 1, 2, 1, 1, 1, 2, 1, 2, 1, 1, 1, 2, 1, 1, 3, 1},
  {1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1},
  {1, 2, 1, 1, 2, 1, 2, 1, 1, 1, 1, 1, 2, 1, 2, 1, 1, 2, 1},
  {1, 2, 2, 2, 2, 1, 2, 2, 2, 1, 2, 2, 2, 1, 2, 2, 2, 2, 1},
  {1, 1, 1, 1, 2, 1, 1, 1, 0, 1, 0, 1, 1, 1, 2, 1, 1, 1, 1},
  {0, 0, 0, 1, 2, 1, 0, 0, 0, 0, 0, 0, 0, 1, 2, 1, 0, 0, 0},
  {1, 1, 1, 1, 2, 1, 0, 1, 1, 0, 1, 1, 0, 1, 2, 1, 1, 1, 1},
  {0, 2, 2, 2, 2, 0, 0, 1, 0, 0, 0, 1, 0, 0, 2, 2, 2, 2, 0},
  {1, 1, 1, 1, 2, 1, 0, 1, 1, 1, 1, 1, 0, 1, 2, 1, 1, 1, 1},
  {0, 0, 0, 1, 2, 1, 0, 0, 0, 0, 0, 0, 0, 1, 2, 1, 0, 0, 0},
  {1, 1, 1, 1, 2, 1, 0, 1, 1, 1, 1, 1, 0, 1, 2, 1, 1, 1, 1},
  {1, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 1},
  {1, 3, 1, 1, 2, 1, 1, 1, 2, 1, 2, 1, 1, 1, 2, 1, 1, 3, 1},
  {1, 2, 2, 1, 2, 2, 2, 2, 2, 0, 2, 2, 2, 2, 2, 1, 2, 2, 1},
  {1, 1, 2, 1, 2, 1, 2, 1, 1, 1, 1, 1, 2, 1, 2, 1, 2, 1, 1},
  {1, 2, 2, 2, 2, 1, 2, 2, 2, 1, 2, 2, 2, 1, 2, 2, 2, 2, 1},
  {1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}
};

int cellSize = 35;
int score = 0;

boolean isGameOver = false;
boolean isWin = false;

PelletArray pellets;
Pacman pacman;
GhostArray ghosts;

enum Strategy { // enum for ghost moving strategy
    CHASE,
    AMBUSH,
    PANIC,
    RANDOM
};

void setup() {
  surface.setSize(maze[0].length * cellSize, maze.length * cellSize);
  rectMode(CENTER);
  initGame();
}

void initGame() {
  /** initializes new game, with pellets, pacman and 4 ghosts **/
  
  score = 0;
  isGameOver = false; 
  isWin = false;
  
  pellets = new PelletArray();
  pacman = new Pacman(9, 15);
  
  ghosts = new GhostArray();
  ghosts.add(new Ghost(9, 9, color(255, 0, 0), Strategy.CHASE, new PVector(0, 0)));
  ghosts.add(new Ghost(8, 9, color(255, 182, 255), Strategy.AMBUSH, new PVector(0, 18)));
  ghosts.add(new Ghost(10, 9, color(0, 255, 255), Strategy.PANIC, new PVector(18, 0)));
  ghosts.add(new Ghost(9, 8, color(255, 182, 85), Strategy.RANDOM, new PVector(18, 18)));

  loop();
}

void draw() {
  background(0);
  drawMaze();
  
  fill(255); 
  textSize(20); 
  textAlign(LEFT, TOP);
  text("Score: " + score, 15, 15);

  pellets.update();
  if (isWin) {
    displayEndScreen("YOU WIN!", color(0, 255, 0)); 
    return;
  }

  pacman.update();
  pacman.display();
  
  ghosts.update();  
  if (isGameOver)
    displayEndScreen("GAME OVER", color(255, 0, 0));
}

void drawMaze() {
  /** draws the maze based on the global array maze **/
  
  noStroke(); 
  fill(20, 20, 80);
  
  for (int row = 0; row < maze.length; row++) {
    for (int col = 0; col < maze[row].length; col++) {
      if (maze[row][col] == 1) 
        rect(col * cellSize + cellSize/2, row * cellSize + cellSize/2, cellSize, cellSize);
    }
  }
}

void displayEndScreen(String msg, color c) {
  /** displays end screen game containing a message, the appropriate colour and the final score **/
  
  fill(c); 
  textAlign(CENTER, CENTER);
  textSize(60);
  text(msg, width/2, height/2 - 40);
  fill(255);
  textSize(30);
  text("Final Score: " + score, width/2, height/2 + 20);
  textSize(20);
  text("PRESS 'R' TO RESTART", width/2, height/2 + 70);
  noLoop();
}

void keyPressed() {
  /** handles pacman direction changes and game restart **/
  
  if ( (isGameOver || isWin) && (key == 'r' || key == 'R') ) 
    initGame();
  
  if (keyCode == UP)
    pacman.setDir(0, -1, PI * 1.5);
  if (keyCode == DOWN)
    pacman.setDir(0, 1, PI * 0.5);
  if (keyCode == LEFT)
    pacman.setDir(-1, 0, PI);
  if (keyCode == RIGHT)
    pacman.setDir(1, 0, 0);
}
