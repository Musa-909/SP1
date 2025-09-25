// This class draws one group title + 4 country rows
class Groups {

  String groupName;         // The groups name
  String[] countries;       // The country names used to make Country obejects

  // Placement and sizes for the groups
  float posX;               // X position of group
  float posY;               // Y start for first row
  float sizeWidth;          // Width of each row box
  float sizeHeight;         // Height of each row box
  int   rowGap;             // Space between rows

  // The color which is used for the stripes on the side of each box
  color boxSideColor;        // light blue or yellow

  // fixed x-position for the color box at the end of the rect
  int boxSideX;

  // array of Country obejekts one for each country
  Country[] items;

  // Constructor
  Groups(String groupName, String[] countries, float posX, float posY, float sizeWidth, float sizeHeight, color boxSideColor, int rowGap, int boxSideX) {

    this.groupName = groupName;     // saves the group name
    this.countries = countries;     // saves the list of countries
    this.posX = posX;               // set X start
    this.posY = posY;               // set Y start
    this.sizeWidth = sizeWidth;     // set box width
    this.sizeHeight = sizeHeight;   // set box height
    this.boxSideColor = boxSideColor; // set stripe color
    this.rowGap  = rowGap;          // set space between rows
    this.boxSideX = boxSideX;       // set X position for stripe

    // Makes a Country object for each name in countries[] and stores them in items[]
    items = new Country[countries.length];
    for (int i = 0; i < countries.length; i++) {
      items[i] = new Country(countries[i]); // also loads flag inside Country
    }
  }


  // A method that displays the group title and all country rows with names, flags, and side color boxes
  void display(PFont headerFont, PFont rowFont, int titleLift, int accentWidth) {

    fill(boxSideColor);                        // title color (same as side color box)
    textFont(headerFont);                      // use header font
    textAlign(CENTER, BOTTOM);                 // center the title
    text(groupName, posX + sizeWidth/2, posY - titleLift); // draw group title

    float rowY = posY;                         // starting Y for first row
  
    // Loops through all countries in items[] and draws each row
    for (int i = 0; i < items.length; i++) {
      items[i].drawRow(posX, rowY, sizeWidth, sizeHeight, rowFont); // draw row: white box + flag + name

      noStroke();                              // no outline on side box
      fill(boxSideColor);                      // set side box color
      rect(boxSideX, rowY, accentWidth, sizeHeight); // draw side color box at the row's right edge

      rowY += sizeHeight + rowGap;             // move Y down for next row
    }
  }
}
