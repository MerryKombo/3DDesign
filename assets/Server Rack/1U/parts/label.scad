module drawLabel(label, labelHeight, labelLength, plateHeight, textExtrusionHeight, feet, fontColor = "white",
plateColor = "yellow") {
    // Fit text into an area
    // Found there: https://stackoverflow.com/a/39564288/2938320

    w = labelHeight;

    // Calculer plutôt la moitié de la diagonale moins la taille du pied moins la largeur des liens... Là, on aura la bonne taille

    union() {
        // cube([length, w, plateHeight]);
        color(plateColor)
            linear_extrude(plateHeight)
                // Rounded corners without BOSL2: with it, every file that uses a label had to include BOSL2 too
                translate([w / 4, w / 4]) offset(r = w / 4, $fn = 100) square([labelLength - w / 2, w / 2]);
        color(fontColor)
            translate([0, w / 2, 0.4])
                linear_extrude(textExtrusionHeight, convexity = 4)
                    resize([labelLength, 0], auto = true)
                        text(label, valign = "center", font = "Isonorm 3098,Isonorm:style=Regular,3098", $fn = 100);
    }
}
