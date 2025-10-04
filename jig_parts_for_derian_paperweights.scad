$fn=100;
outerDiameter = 69;
innerDiameter = 63;
cutMargin = 1;
wallThickness = 5;
jigHeight = 40;
cupHeight = 10;
pinSpacing = 2;
pinHeight = 3;
insertionHandleHeight = 15;
insertionHandleAngle = 20;
pushDownTolerance = 1;
separation = outerDiameter + 5;

translate([-separation,-separation,0]) feltCuttingJig();
translate([-separation,separation,0]) alignmentCup();
paperCuttingJig();
translate([separation,separation,cupHeight + insertionHandleHeight]) rotate([180,0,0]) paperInsertionJig();
translate([separation,-separation,0]) pushDownCup();

module pushDownCup() {
    difference() {
        cylinder(h = wallThickness + cupHeight + insertionHandleHeight, d = innerDiameter - pushDownTolerance);
        translate([0,0,wallThickness]) cylinder(h = cupHeight + insertionHandleHeight + 1, d = innerDiameter - pushDownTolerance - wallThickness*2);
    }
}

module paperInsertionJig() {
    difference() {
        cylinder(h = cupHeight + insertionHandleHeight, d = outerDiameter - pushDownTolerance);
        translate([0,0,-1]) cylinder(h = cupHeight + insertionHandleHeight + 2, d = innerDiameter);
        translate([pinSpacing/2, pinSpacing/2, -1]) cube([outerDiameter, outerDiameter, pinHeight]);
        translate([pinSpacing/2, -pinSpacing/2-outerDiameter, -1]) cube([outerDiameter, outerDiameter, pinHeight]);
        translate([-pinSpacing/2-outerDiameter, pinSpacing/2, -1]) cube([outerDiameter, outerDiameter, pinHeight]);
        translate([-pinSpacing/2-outerDiameter, -pinSpacing/2-outerDiameter, -1]) cube([outerDiameter, outerDiameter, pinHeight]);
        translate([0,0,cupHeight]) linear_extrude(insertionHandleHeight + 1) polygon([[0,0],[(outerDiameter+1) * sin(90-insertionHandleAngle),(outerDiameter+1)*cos(90-insertionHandleAngle)],[outerDiameter+1, outerDiameter+1],[-outerDiameter-1,outerDiameter+1],[(outerDiameter+1) * sin(insertionHandleAngle-90),(outerDiameter+1)*cos(insertionHandleAngle-90)],[0,0]]);
        translate([0,0,cupHeight]) rotate([0,0,180]) linear_extrude(insertionHandleHeight + 1) polygon([[0,0],[(outerDiameter+1) * sin(90-insertionHandleAngle),(outerDiameter+1)*cos(90-insertionHandleAngle)],[outerDiameter+1, outerDiameter+1],[-outerDiameter-1,outerDiameter+1],[(outerDiameter+1) * sin(insertionHandleAngle-90),(outerDiameter+1)*cos(insertionHandleAngle-90)],[0,0]]);
    }
}

module paperCuttingJig() {
    difference() {
        cylinder(h = jigHeight, d = innerDiameter - cutMargin);
        translate([0,0,-1]) cylinder(h = jigHeight + 2, d = innerDiameter - cutMargin - wallThickness*2);
    }
}

module alignmentCup() {
    difference() {
        cylinder(h = wallThickness + cupHeight, d = outerDiameter + wallThickness);
        translate([0,0,wallThickness]) cylinder(h = cupHeight + 1, d = outerDiameter);
    }
}

module feltCuttingJig() {
    difference() {
        cylinder(h = jigHeight, d = outerDiameter - cutMargin);
        translate([0,0,-1]) cylinder(h = jigHeight + 2, d = outerDiameter - cutMargin - wallThickness*2);
    }
}
