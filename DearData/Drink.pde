class Drink {
  String date, time, type, temperature, size, where;
  float x, y;

  Drink(String date, String time, String type,
    String temperature, String size, String where) {
    this.date = date;
    this.time = time;
    this.type = type;
    this.temperature = temperature;
    this.size = size;
    this.where = where;
  }

  color getColour() {
    if (type.equals("water")) return color(80, 160, 255);
    if (type.equals("tea")) return color(186, 117, 23);
    if (type.equals("coffee")) return color(100, 60, 30);
    if (type.equals("iced coffee")) return color(190, 150, 110);
    if (type.equals("latte")) return color(210, 180, 140);
    if (type.equals("hot chocolate")) return color(150, 60, 30);
    if (type.equals("smoothie")) return color(220, 80, 140);
    if (type.equals("soda")) return color(230, 50, 50);
    if (type.equals("milkshake")) return color(170, 120, 220);
    return color(150);
  }

  float getHour() {
    String[] parts = split(time, ':');
    return int(parts[0]) + int(parts[1]) / 60.0;
  }

  float getDiameter() {
    if (size.equals("small")) return 8;
    if (size.equals("medium")) return 12;
    return 16;
  }

  void display() {
    if (temperature.equals("hot")) {
      noStroke();
      fill(getColour());
    } else {
      noFill();
      stroke(getColour());
      strokeWeight(2);
    }
    ellipse(x, y, getDiameter(), getDiameter());
  }

  boolean isHovered() {
    return dist(mouseX, mouseY, x, y) < getDiameter() / 2 + 3;
  }

  void showInfo() {
    String info = type + " (" + temperature + ", " + size + ")\n"
      + date + " at " + time + "\n"
      + "at " + where;
    float bx = min(mouseX + 12, width - 210);
    float by = min(mouseY + 12, height - 75);
    fill(255);
    stroke(0);
    strokeWeight(1);
    rect(bx, by, 200, 62, 6);
    fill(0);
    noStroke();
    textAlign(LEFT, TOP);
    textSize(12);
    text(info, bx + 8, by + 6);
  }
}
