// In its own file, loaded with "use": module.scad includes BOSL2, which has another bezier_curve()
use <dotSCAD/hull_polyline3d.scad>;
use <dotSCAD/bezier_curve.scad>;

module beziersPath(radius, trackLength, wallThickness, width, pinDepth) {
    t_step = 0.05;
    startingPoint = [0, radius];
    secondPoint = [radius * 1.1, radius];
    //firstArcAnglePoint = [radius * cos(firstArcAngle), radius * sin(firstArcAngle)];
    thirdPoint = [1.3 * radius, radius * .5];
    endingPoint = [1.8 * radius, radius * .1];
    endingEndingPoint = [2 * radius, - 1.2];
    endingEndingEndingPoint = [3.4 * radius, - .4];
    bezierCurvePoints = bezier_curve(t_step, [startingPoint, secondPoint, thirdPoint,
        endingPoint, endingEndingPoint, endingEndingEndingPoint]);
    linear_extrude(height = pinDepth) projection() translate([- 0.1, 0, 0])  hull_polyline3d(
    bezierCurvePoints, diameter = width, $fn = 24);
    /*
        secondBezierCurvePoints = bezier_curve(t_step, [p2, p4, p5]);
        color("purple") linear_extrude(height = width) projection() translate([- 0.1, 0, 0])
            hull_polyline3d(secondBezierCurvePoints, diameter = 0.1, $fn = 24);*/
}
