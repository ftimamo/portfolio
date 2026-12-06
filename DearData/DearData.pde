Table table;
ArrayList<Drink> drinks = new ArrayList<Drink>();
ArrayList<String> days = new ArrayList<String>();

int cols = 10;
float cellSize = 100;
float clockRadius = 36;
float startX = 100;
float startY = 130;

void setup() {
  size(1100, 850);
  table = loadTable("data.csv", "header");

  for (TableRow row : table.rows()) {
    String temp = row.getString("temperature");
    if (temp == null || temp.trim().equals("")) {
      continue;
    }
    Drink d = new Drink(
      row.getString("date").trim(),
      row.getString("time").trim(),
      row.getString("drink").trim(),
      temp.trim(),
      row.getString("size").trim(),
      row.getString("where").trim()
      );
    drinks.add(d);
    if (!days.contains(d.date)) {
      days.add(d.date);
    }
  }

  for (Drink d : drinks) {
    int dayIndex = days.indexOf(d.date);
    float cx = startX + (dayIndex % cols) * cellSize;
    float cy = startY + (dayIndex / cols) * cellSize;
    float angle = map(d.getHour(), 0, 24, -HALF_PI, TWO_PI - HALF_PI);
    d.x = cx + cos(angle) * clockRadius;
    d.y = cy + sin(angle) * clockRadius;
  }

  println(drinks.size() + " drinks over " + days.size() + " days");
}

void draw() {
  background(255);

  fill(0);
  textAlign(CENTER, BASELINE);
  textSize(24);
  text("A Day in Drinks", width / 2, 50);
  textSize(13);
  fill(120);
  text(drinks.size() + " drinks over " + days.size() + " days", width / 2, 75);

  for (int i = 0; i < days.size(); i++) {
    float cx = startX + (i % cols) * cellSize;
    float cy = startY + (i / cols) * cellSize;
    noFill();
    stroke(220);
    strokeWeight(1);
    ellipse(cx, cy, clockRadius * 2, clockRadius * 2);
    fill(120);
    noStroke();
    textSize(10);
    text(days.get(i).substring(5), cx, cy + 4);
  }

  for (Drink d : drinks) {
    d.display();
  }

  drawLegend();

  for (Drink d : drinks) {
    if (d.isHovered()) {
      d.showInfo();
    }
  }
}

void drawLegend() {
  String[] names = {"water", "tea", "coffee", "iced coffee",
    "latte", "hot chocolate", "smoothie", "soda", "milkshake"};
  float lx = 100;
  float ly = 740;
  textAlign(LEFT, CENTER);
  textSize(12);

  for (int i = 0; i < names.length; i++) {
    Drink sample = new Drink("", "00:00", names[i], "hot", "medium", "");
    noStroke();
    fill(sample.getColour());
    ellipse(lx + i * 108, ly, 12, 12);
    fill(60);
    text(names[i], lx + i * 108 + 12, ly);
  }

  fill(60);
  text("Filled = hot     Outline = cold     Bigger = larger drink     "
    + "Midnight at the top, midday at the bottom     Hover over a drink for details",
    lx - 6, ly + 35);
}
