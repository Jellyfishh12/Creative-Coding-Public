//Constants
import java.awt.Color;
int[][] shipCounts = {
  { 6, 17, 18, 14, 17, 21, 21, 20, 13, 11 },
  { 5, 17, 17, 16, 19, 22, 19, 19, 13, 18 },
  {14, 14, 18, 16, 15, 20, 19, 17, 14, 22 },
  {19, 21, 24, 19, 19, 23, 11, 18, 11, 24 },
  {18, 14, 16, 12, 13, 21, 14, 18, 14, 21 },
  { 9, 14, 17, 15, 16, 22, 14, 11, 16, 15 },
  {12, 14, 18, 21, 20, 24, 23, 18, 19, 18 },
  {22, 19, 20, 21, 16, 11, 18, 15, 19, 14 },
  {18, 22, 25, 27, 26, 18, 22, 16, 16, 9 },
  {14, 14, 15, 18, 20, 14, 19, 11, 14, 9 }
};


void setup() {
  size(1000, 800);    // screen size
  stroke(0);         // black line
  strokeWeight(2);   // line thickness
  textSize(50);      // size of text
  fill(0);
  background(0, 157, 196);   // color of the background
  textAlign(CENTER, CENTER); // allignment of text
}
void draw() {
  drawGradientBox();  // draw the red gradient FIRST so lines and numbers sit on top
  fill(220); // temp change fill to grey for the grid
  square(getPosition(0), getPosition(0), getPosition(10));
  drawShipCounts();
  fill(0);  // restore fill to black
  stroke(0);           // restore black lines after the gradient
  strokeWeight(2);



  // Border lines ([])
  line(getPosition(0), getPosition(0), getPosition(11), getPosition(0));
  line(getPosition(0), getPosition(0), getPosition(0), getPosition(11));
  line(getPosition(0), getPosition(11), getPosition(11), getPosition(11));
  line(getPosition(11), getPosition(0), getPosition(11), getPosition(11));

  // Vertical grid lines (|)
  for (int i = 1; i <= 11; i++) {
    line(getPosition(i), getPosition(0),
      getPosition(i), getPosition(11));
  }

  // Horizontal grid lines(-)
  for (int i = 1; i <= 11; i++) {
    line(getPosition(0), getPosition(i),
      getPosition(11), getPosition(i));
  }

  // Letters A-J
  for (int i = 0; i < 10; i++) {             // 0-10, i = i + 1
    text(char('A' + i), getPosition(i) + 91, 93); // A-J, getPos +91 makes it go sideways, 93 y axis
  }
  // + 91 skips the cell on the top right
  // Numbers 1-10
  for (int i = 0; i < 10; i++) {
    text(i + 1, 93, getPosition(i) + 91); // 1-10, x- coord 93, getPos +91 makes it go down the cells
  }



  //GRADIENT SECTION (right box)

  // Numbers 0-30 for the gradient
  for (int i = 0; i < 31; i+=10) {
    text(i, 840, 775 - getPosition(i/3));
  }

  // Border lines for the gradient
  line(getPosition(13), getPosition(0), getPosition(13), getPosition(11));   // left
  line(getPosition(13), getPosition(0), getPosition(14), getPosition(0));   // top
  line(getPosition(14), getPosition(0), getPosition(14), getPosition(11));   // right
  line(getPosition(13), getPosition(11), getPosition(14), getPosition(11));   // bottom
}

// light red (almost white) at the bottom, strong red at the top
void drawGradientBox() {
  int left = getPosition(13);
  int right = getPosition(14);
  int top = getPosition(0);
  int bottom = getPosition(11);
  int boxHeight = bottom - top;

  noStroke();
  // Draw one thin row at a time, from the top of the box downwards
  for (int y = 0; y < boxHeight; y++) {    //repeats for how long the boxheight is (if the box is 10m tall, it would repeat from 0-10)
    float t = (float)y / boxHeight;   // 0 at the top, 1 at the bottom
    // lerpcolor is one colour to another. 1st color = strong red, 2nd colour = very light red
    color c = lerpColor(color(224, 32, 32), color(255, 232, 232), t);  // t
    fill(c);
    rect(left + 1, top + y, right - left - 2, 1);
  }

  // comment for line 76: if boxheight = 10, t = 0/10, then 1/10, then 2/10 until
  // it reaches higher like 11/10, t is how blended the color is, t=0 is first color
  // (dark red) and t = 1 is 2nd color (light red) on line 78.
  // c is the color established in lines 78 at the start.

  //sorry i had to comment this much, this part really confused me but now its good. :)
}


// red circles here 

void drawShipCounts() {
  int row = 0;  // will read rows 0-9 (10 rows)

  while (row < shipCounts.length) {   // tells us how many rows there are, and repeats that many amounts
    int col = 0; // will read collumn 0-9 (10 collumns)

    while (col < shipCounts[row].length) { // tells us how many collumns there are, and repeats that many amounts
      int count = 0;

      while (count < shipCounts[row][col]) { // draws the circle the amount of times of the value, (if the value is 6, it will draw the circle 6 times, creating a layer of red

        noStroke();  // allows the circles to not have a border

        float t = map(shipCounts[row][col], 0, 30, 0, 1); //this determinds the amount of blend, so we can have a gradient of red
                                  // for example, numbers 0-30 will be given a value 0-1, 0=0, 30=1,
        color circleColour = lerpColor(
          color(255, 232, 232),    // 0-1 represents the amount of lerpcolour, first one being light red/pinkish
          color(224, 32, 32),      // and 1 being dark red, this way we can have the same gradient as we did earlier.
          t
        );

        fill(circleColour);

        float x = getPosition(col) + 93;      // works with a 2d array
        float y = getPosition(row) + 93;

        float circleSize = shipCounts[row][col];   // takes the value from the array, and sets the size of that circle to 3 times the amount of the value
        ellipse(x, y, circleSize*3, circleSize*3); // for example, A1 is 6 so the size is 6*3, D9 is 27 so the size is 27*3
        

        count++;  //keeps count 
      }

      col++;
    }

    row++;
  }
}


// Method that returns a grid coordinate
int getPosition(int cell) {         // this gets the coordinate of each cell's center, 62, 124, 186.....
  return 62 + (cell * 62);        // cell 1 is coordinates 62, cell 2 is 62+62, 3 is 62+62+62 and so on
}
