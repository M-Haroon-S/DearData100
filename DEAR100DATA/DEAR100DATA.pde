Table table;
Plate[] plates = new Plate[100];
PImage plateImage;

int mode = 1;
int rows = 10;
int cols = 10;

float gridTop = 20;
float cellW;
float cellH;

void setup() {
  noStroke();
  size(900, 700);
  background(#D8CDA6);

  table = loadTable("dearData_100 - Sheet1.csv", "header");

  println("Data items: " + table.getRowCount());

  cellW = width / cols;
  cellH = (height - gridTop - 50) / rows;

  plateImage = loadImage("WhitePlate.png");
}

void draw() {

  background(#D8CDA6);

  // Current mode
  String heading = "";

  if (mode == 1) heading = "Taste";
  if (mode == 2) heading = "Meal Time";
  if (mode == 3) heading = "Homemade / Bought";
  if (mode == 4) heading = "Price";

  fill(50);
  textSize(18);
  textAlign(CENTER);
  text(heading, width/2, 15);

  if (plateImage == null) {
    println("Plate image could not be loaded!");
    exit();
  }

  // Display the 100 data items
  for (int i = 0; i < table.getRowCount() && i < 100; i++) {

    int r = i / cols;
    int c = i % cols;

    float x = c * cellW + cellW/2;
    float y = gridTop + r * cellH + cellH/2;

    TableRow item = table.getRow(i);

    String taste = item.getString("taste");
    String time = item.getString("time");
    String source = item.getString("homemade/bought");

    float price = getPrice(item.getString("price"));

    // Plate size
    float diameter;

    if (mode == 1) {


      if (taste.equalsIgnoreCase("amazing")) {
        diameter = 90;
      } else if (taste.equalsIgnoreCase("good")) {
        diameter = 65;
      } else if (taste.equalsIgnoreCase("okay")) {
        diameter = 50;
      } else {
        diameter = 45;
      }
    } else {
      diameter = min(cellW, cellH) * 0.95;
    }

    plates[i] = new Plate(x, y, diameter, plateImage);
    plates[i].display();

    float s = min(cellW, cellH) * 0.30;



    // MODE 2: MEAL TIME
    if (mode == 2) {

      if (time.equalsIgnoreCase("breakfast")) {
        fill(255, 180, 80);
      } else if (time.equalsIgnoreCase("lunch")) {
        fill(90, 160, 230);
      } else if (time.equalsIgnoreCase("dinner")) {
        fill(150, 100, 200);
      } else if (time.equalsIgnoreCase("snack")) {
        fill(100, 190, 140);
      } else {
        fill(170);
      }

      ellipse(x, y, s, s);
    }

    // MODE 3: HOMEMADE / BOUGHT
    else if (mode == 3) {

      fill(100, 160, 210);

      if (source.equalsIgnoreCase("homemade")) {
        ellipse(x, y, s, s);
      } else {
        rectMode(CENTER);
        rect(x, y, s, s);
      }
    }

    // MODE 4: PRICE
    else if (mode == 4) {

      if (price >= 0) {

        float barHeight = map(price, 0, 20, 0, cellH * 0.7);
        barHeight = constrain(barHeight, 0, cellH * 0.7);

        fill(80, 150, 190);
        rectMode(CENTER);

        rect(x, y + cellH * 0.35 - barHeight/2,
          s * 0.65, barHeight);
      } else {
        fill(170);
        circle(x, y, 8);
      }
    }

    // Hover interaction
    if (mouseX > c * cellW &&
      mouseX < (c + 1) * cellW &&
      mouseY > gridTop + r * cellH &&
      mouseY < gridTop + (r + 1) * cellH) {

      fill(20);
      textAlign(CENTER);
      textSize(16);
      textAlign(CENTER);
      textSize(16);

      if  (mode == 2) {
        text(
          item.getString("time"),
          width/2,
          height - 15);
      } else if (mode == 3) {
        text(
          item.getString("homemade/bought"),
          width/2,
          height - 15);
      } else
        text(item.getString("meal") + " | " + taste + " | " + item.getString("price"), width/2, height - 15 );
    }
  }
}

// Convert prices into numbers
float getPrice(String value) {

  if (value == null) return -1;

  value = trim(value);
  value = value.replace("£", "");
  value = value.replace(",", "");

  if (value.equalsIgnoreCase("free") ||
    value.equalsIgnoreCase("n/a") ||
    value.equals("")) {
    return -1;
  }

  try {
    return Float.parseFloat(value);
  }
  catch (Exception e) {
    return -1;
  }
}

// Keyboard controls
void keyPressed() {

  if (key == '1') mode = 1;
  if (key == '2') mode = 2;
  if (key == '3') mode = 3;
  if (key == '4') mode = 4;
}
