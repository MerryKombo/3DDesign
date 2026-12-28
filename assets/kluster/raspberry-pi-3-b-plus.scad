include <SBC_Model_Framework/sbc_models.scad>
include <NopSCADlib/utils/core/core.scad>

// sbc("rpi3b+");
sbc_model = ["rpi3b+"];
s = search(sbc_model, sbc_data);

// Layout of sbc_data: model name, list of notes, then 11 values for each part of the board:
// class, type, pcb id, x, y, z, side, rotation, [size], [data], [mask]
sbc_board = sbc_data[s[0]];
function sbc_parts(class) = [for (i = [2 : 11 : len(sbc_board) - 1]) if (sbc_board[i] == class) i];

pcb_index = sbc_parts("pcb")[0];
pcbsize_x = sbc_board[pcb_index + 8].x;
pcbsize_y = sbc_board[pcb_index + 8].y;
pcbsize_z = sbc_board[pcb_index + 8].z;
pcbcorner_radius = sbc_board[pcb_index + 9][0];
sbc_topmax_component_z = sbc_board[pcb_index + 9][5];
// x, y and diameter of each hole
holes = [for (i = sbc_parts("pcbhole")) [sbc_board[i + 3], sbc_board[i + 4], sbc_board[i + 8][0]]];
function getHoleSize() = holes[0][2];
function getHole(holeNumber = 0) = holes[holeNumber];
echo("pcbsize_x: ", pcbsize_x);
echo("pcbsize_y: ", pcbsize_y);
echo("pcbsize_z: ", pcbsize_z);
echo("pcbcorner_radius: ", pcbcorner_radius);
echo("sbc_topmax_component_z: ", sbc_topmax_component_z);

module k_sbc() {
    sbc("rpi3b+");
}

module label(custom_text = "Dami-1", custom_font_size = 5, custom_plate_thickness = 0.4, custom_text_thickness = 0.8) {
    // The model of the board
    model = "RPi 3B+";
    text = custom_text;
    echo("model: ", model);
    echo("text: ", text);
    // The size of the text
    text_size = custom_font_size;
    echo("text_size: ", text_size);
    // The font of the text
    font = "Isonorm 3098";
    echo("font: ", font);
    //Size from text
    tm = textmetrics(text, size = text_size, font = font);
    echo("tm: ", tm);
    textsize = tm.size; //array
    echo("textsize: ", textsize);
    textpos = tm.position; //array
    echo("textpos: ", textpos);
    textwidth = textsize[1];
    echo("textwidth: ", textwidth);
    shift_back = textpos[0];
    echo("shift_back: ", shift_back);

    // The thickness of the text
    text_thickness = custom_text_thickness;
    echo("text_thickness: ", text_thickness);
    // The thickness of the plate
    plateThickness = custom_plate_thickness;
    echo("plateThickness: ", plateThickness);
    // The position of the text
    text_position = [0, 0, plateThickness];
    echo("text_position: ", text_position);
    roundedRectangleLength = textsize.x * 3 / 2;
    echo("roundedRectangleLength: ", roundedRectangleLength);
    roundedRectangleWidth = textsize.y * 3 / 2;
    echo("roundedRectangleWidth: ", roundedRectangleWidth);
    // The plate that will receive the text
    difference() {
        union() {
            color("black")
                // The plate
                hull() {
                    color("black")
                        rounded_rectangle([roundedRectangleLength, roundedRectangleWidth, plateThickness], 3);
                    // We should add on the right of the plate a hole to fix the plate on the board
                    // The hole should be of the size of the screw, which is 3, and can be found in the getHoleSize() function
                    // The hole should be at the same height as the text
                    // The hole should be at the same distance from the text as the text is from the origin
                    echo("getHoleSize(): ", getHoleSize());
                    echo("hole 0", getHole());
                    translate([roundedRectangleLength / 2 + getHole().x, 0, 0])
                        color("red")
                            translate([0, 0, 0.5])
                                cylinder(h = plateThickness, r = roundedRectangleWidth / 2, center = true);
                }
            // Create the 3D text
            color("white")
                translate(text_position)
                    linear_extrude(height = text_thickness)
                        text(text = text, size = text_size, halign = "center", valign = "center", font = font);
        }
        translate([roundedRectangleLength / 2 + getHole().x, 0, plateThickness])
            color("blue")
                cylinder(h = 4, r = getHoleSize() / 2, center = true);
    }
}


module labelWithACrook(custom_text = "Dami-1", custom_font_size = 5, custom_plate_thickness = 0.4, custom_text_thickness = 0.8) {
    // The model of the board
    model = "RPi 3B+";
    text = custom_text;
    echo("model: ", model);
    echo("text: ", text);
    // The size of the text
    text_size = custom_font_size;
    echo("text_size: ", text_size);
    // The font of the text
    font = "Isonorm 3098";
    echo("font: ", font);
    //Size from text
    tm = textmetrics(text, size = text_size, font = font);
    echo("tm: ", tm);
    textsize = tm.size; //array
    echo("textsize: ", textsize);
    textpos = tm.position; //array
    echo("textpos: ", textpos);
    textwidth = textsize[1];
    echo("textwidth: ", textwidth);
    shift_back = textpos[0];
    echo("shift_back: ", shift_back);

    // The thickness of the text
    text_thickness = custom_text_thickness;
    echo("text_thickness: ", text_thickness);
    // The thickness of the plate
    plateThickness = custom_plate_thickness;
    echo("plateThickness: ", plateThickness);
    // The position of the text
    text_position = [0, 0, plateThickness];
    echo("text_position: ", text_position);
    roundedRectangleLength = textsize.x * 3 / 2;
    echo("roundedRectangleLength: ", roundedRectangleLength);
    roundedRectangleWidth = textsize.y * 3 / 2;
    echo("roundedRectangleWidth: ", roundedRectangleWidth);
    // The plate that will receive the text
    difference() {
        union() {
            color("black")
                // The plate
                union() {
                    color("black")
                        hull() {
                            rounded_rectangle([roundedRectangleLength, roundedRectangleWidth, plateThickness], 3);
                            // We should add on the right of the plate a hole to fix the plate on the board
                            // The hole should be of the size of the screw, which is 3, and can be found in the getHoleSize() function
                            // The hole should be at the same height as the text
                            // The hole should be at the same distance from the text as the text is from the origin
                            echo("getHoleSize(): ", getHoleSize());
                            echo("hole 0", getHole());
                            translate([roundedRectangleLength / 2 + getHole().x, 0, 0])
                                color("red")
                                    translate([0, 0, 0.5])
                                        cylinder(h = plateThickness, r = roundedRectangleWidth / 2, center = true);
                        }
                    // TODO: add a smooth edge on the elbow, as we now have a 90° angle, and that's not beautiful.
                    translate([roundedRectangleLength / 2 + getHole().x, 0, 0])
                        hull() {
                            color("red")
                                translate([0, 0, 0.5])
                                    cylinder(h = plateThickness, r = roundedRectangleWidth / 2, center = true);
                            color("red")
                                translate([0, -roundedRectangleWidth, 0.5])
                                    cylinder(h = plateThickness, r = roundedRectangleWidth / 2, center = true);
                        }
                }
            // Create the 3D text
            color("white")
                translate(text_position)
                    linear_extrude(height = text_thickness)
                        text(text = text, size = text_size, halign = "center", valign = "center", font = font);
        }
        translate([roundedRectangleLength / 2 + getHole().x, -roundedRectangleWidth, plateThickness])
            color("blue")
                cylinder(h = 4, r = getHoleSize() / 2, center = true);
    }
}

//translate([7.1904 / 2, -22.6088 / 2, -.4])     rotate([0, 0, 90])         labelWithACrook(custom_text = "Dami-1",custom_font_size = 5, custom_plate_thickness = 0.4, custom_text_thickness = 0.8);

module fosdemLabels() {
    machines = [
            ["Dami", "3B+", 3],
            ["Dami", "3B", 5],
            ["Goun", "3B+", 3]
        ];

    for (machine = [0 : len(machines) - 1]) {
        owner = machines[machine][0];
        type = machines[machine][1];
        count = machines[machine][2];

        for (i = [1 : count]) {
            label_text = str(owner, "-", type, "-", i);
            translate([15 * i, -46.5 * machine, -.4]) // Adjusted values here
                rotate([0, 0, 90])
                    labelWithACrook(custom_text = label_text, custom_font_size = 5, custom_plate_thickness = 0.4,
                    custom_text_thickness = 0.8);
        }
    }
}

// fosdemLabels();