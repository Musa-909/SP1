// This class draws country rows with flags and names
class Country {

  String name;     // Country name
  PImage flag;     // Country flag image

  // Constructor
  Country(String name) {

    this.name = name; // saves the name

    // Loads the flag images from the folder based on which country name
    String file = "Flags/" + name + ".png";
    flag = loadImage(file);
  }

  // A method to draw one row with background, flag, and name
  void drawRow(float x, float y, float w, float h, PFont rowFont) {

    // White background box for each row
    noStroke();             // no border around the box
    fill(255);              // fill with white
    rect(x, y, w, h);       // draw the rectangle

    // Draws the flag on the left side
    if (flag != null) {     // check if image was loaded correctly
      image(flag, x, y, 55, h);  // draws the flag, fixed with a width of 55
    }

    // Draws the country name next to the flag
    fill(0);                           // black text
    textFont(rowFont);                 // use the row font
    textAlign(LEFT, CENTER);           // align left, vertically centered
    text(name, x + 60, y + h/2);       // draw the country name
  }
}
