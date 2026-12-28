// Example, drawn when this file is opened: the Orange Pi Zero. "use" does not draw it
feet_feet([[0, 0, 0], [42.11, 0, 0], [0, 40.11, 0], [42.11, 40.11, 0]], 3, 9, 3, 7);


module feet_foot(point, holeSize, baseSize, baseHeight, totalHeight, footSize = 5) {
    difference() {
                  cylinder(r=footSize/2, h=baseHeight, $fn=100);
                color("red") translate([0,0,-0.5]) cylinder(r=holeSize/2, h=totalHeight+1, $fn=100);
    }
 }
 
 module feet_feet(points, holeSize, baseSize, baseHeight, totalHeight, footSize = 5) {
     for (point = points) {
         translate (point) feet_foot(point, holeSize, baseSize, baseHeight, totalHeight, footSize);
     }
 }
