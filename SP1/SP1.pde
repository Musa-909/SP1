//SP1

// Data:

  // The titles for the different groups
  String[] groupTitles = { "GROUP A", "GROUP B", "GROUP C", "GROUP D" };

  // A 2d array that has Country names inside each of the different groups
  String[][] countryNames = {
    { "RUSSIA", "SAUDI ARABIA", "EGYPT", "URUGUAY" },
    { "PORTUGAL", "SPAIN", "MOROCCO", "IRAN" },
    { "FRANCE", "AUSTRALIA", "PERU", "DENMARK" },
    { "ARGENTINA", "ICELAND", "CROATIA", "NIGERIA" }
  };

  // Group objects
  Groups groupA;
  Groups groupB;
  Groups groupC;
  Groups groupD;

  // Global variables:

  // Colors
  color backgroundColor = #2A3956;   // Dark blue background
  color lightBlue = #00D8FF;         // Light blue for group A and C
  color yellow = #FFE900;            // Yellow for group B and D
  color whiteLine = 255;             // White line in the middle

  // Fonts
  PFont headerFont;                  // Font for group titles
  PFont rowFont;                     // Font for country names

  // Layout numbers
  int divWidth = 3;                  // Width of middle line
  int rowHeight = 28;                // Height of each row
  int rowGap = 4;                    // Space between rows
  int titleLiftTop = 2;              // A & C title just above rows
  int titleLiftBottom = 2;           // B & D title just above rows

  // Box side 
  int boxSideWidth = 8;              // Width of the colored box on the side
  int leftBoxSideX;                  // X position for left side box (set in setup)
  int rightBoxSideX;                 // X position for right side box (set in setup)

 void setup() {
  size(900, 300);                  // Sets the window size

  // Sets fonts for titles and country names
  headerFont = createFont("Arial-BoldMT", 15);
  rowFont = createFont("Arial-BoldMT", 23);

  // colorbox x positions
  leftBoxSideX = width/2 - 15;     // Position for left column box
  rightBoxSideX = width - 10;      // Position for right column box

  // Left column size and position
  int leftX = 0;
  int leftW = leftBoxSideX;

  // Right column size and position
  int rightX = width/2 + 7;
  int rightW = rightBoxSideX - rightX;

  int topY = 20;                             // the starting y position for groups A and C (top groups)
  int bottomY = (int) (height * 0.57);       // the starting y position for groups B and D (bottom groups)

  // Creates groups with a title, countries[], startX, startY, columnWidth, rowHeight, boxSideColor, rowGap, boxSideX
  groupA = new Groups(groupTitles[0], countryNames[0], leftX, topY, leftW, rowHeight, lightBlue, rowGap, leftBoxSideX);
  groupB = new Groups(groupTitles[1], countryNames[1], leftX, bottomY, leftW, rowHeight, yellow, rowGap, leftBoxSideX);
  groupC = new Groups(groupTitles[2], countryNames[2], rightX, topY, rightW, rowHeight, lightBlue, rowGap, rightBoxSideX);
  groupD = new Groups(groupTitles[3], countryNames[3], rightX, bottomY, rightW, rowHeight, yellow, rowGap, rightBoxSideX);
}

void draw() {
  background(backgroundColor);

  // Draws the middle white line
  divider();

  // Draws each group with: fonts, title offset, stripe width
  groupA.display(headerFont, rowFont, titleLiftTop, boxSideWidth);
  groupB.display(headerFont, rowFont, titleLiftBottom, boxSideWidth);
  groupC.display(headerFont, rowFont, titleLiftTop, boxSideWidth);
  groupD.display(headerFont, rowFont, titleLiftBottom, boxSideWidth);
}

 // Method to draw the white line in the middle
void divider() {
  stroke(whiteLine);
  strokeWeight(divWidth);
  line(width/2, 0, width/2, height);
}
