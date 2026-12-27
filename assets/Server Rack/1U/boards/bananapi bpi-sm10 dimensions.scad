// Banana Pi BPI-SM10 (SpacemiT K3-CoM260 kit), carrier board without its plastic tray.
// NOT MEASURED on the board: print bananapi_bpi_sm10_dimensions_verifier() first.
// The vendor DXF and STEP files only cover the plug-in module. The carrier has the layout of the Jetson Orin
// Nano developer kit, so the values come from NVIDIA:
// - feet, size, holesOffset: 3D STEP model of the kit (P3766), the holes of the carrier are 2.75 mm wide there
// - height, portsOverhang: specification SP-11324-001, figures 4-1 and 4-2, read on the drawings
feet = [[0,0,0], [86,0,0], [0,58,0], [86,58,0]];
size = [100, 79, 1.57];
// Top of the board (heatsink and fan included), bottom of the board
height = [28.3, 4.3];
// From the board corner (DC jack side, ports edge) to the first hole
holesOffset = [4, 17];
// The ports go past the edge of the board
portsOverhang = 1.8;
// M2.5
holeSize = 2.9;
baseSize = 9;
footSize = 5;
baseHeight = 3;
// The links between the feet end 5.5 mm up, and the M.2 slots need 4.3 mm under the board
totalHeight = 10;
linkThickness = 3;
linkHeight = 2;
verifierPlateThickness = 0.4;
drillTemplateThickness = 1;
drillTemplateGuideHeight = 20;
hotShoeHeightClearance = 5;
lengthFromBoardHarnessToEars = 20;
earsHoleDiameter = 4;
