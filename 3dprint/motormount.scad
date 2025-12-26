// --- Parameter ---

// Durchmesser des Freiraums um die Achse (Standard: 24mm, max ca. 30mm bevor es die Schrauben berührt)
axis_cutout_dia = 25; 

// Wandstärke der Halterung
wall_thickness = 5;

// Länge der Basisplatte (wie weit sie nach vorne ragt)
base_length = 20; 

// Durchmesser der Befestigungslöcher für den Tisch
mount_hole_dia = 4.5; 

// Feinheit der Rundungen
$fn = 60;

// --- NEMA 17 Konstanten (Nicht ändern) ---
motor_width = 42.3;
hole_spacing = 31;
center_height = motor_width / 2; // Mitte der Achse vom Boden aus

// --- Modell ---

difference() {
    union() {
        // 1. Vertikale Platte (Motorflansch)
        translate([0, 0, 0])
            cube([motor_width, wall_thickness, motor_width]);
        
        // 2. Horizontale Platte (Basis zum Anschrauben)
        // Sie ragt nach vorne weg (negative Y-Richtung im lokalen Bezug, hier positive Y wegen Drehung)
        translate([0, -base_length, 0])
            cube([motor_width, base_length, wall_thickness]);
            
        // 3. Verstärkungs-Dreiecke (Gussets) links und rechts
        // Diese sorgen dafür, dass der Winkel nicht bricht
        add_gusset(0); // Links
        add_gusset(motor_width - wall_thickness + 2); // Rechts
    }

    // --- Löcher abziehen ---
    
    // A. NEMA 17 Befestigungslöcher (4 Stück)
    // Wir positionieren diese relativ zur Mitte der Platte
    translate([motor_width/2, wall_thickness + 1, motor_width/2])
        rotate([90, 0, 0]) {
            // M3 Löcher für den Motor
            for (x = [-1, 1]) {
                for (y = [1]) {
                    translate([x * hole_spacing/2, y * hole_spacing/2, 0])
                        cylinder(h = wall_thickness + 10, d = 3.5, center = false);
                    
                    // Optional: Senkkopf-Vertiefung (auskommentieren, falls nicht gewünscht)
                    //translate([x * hole_spacing/2, y * hole_spacing/2, -2])
                    //    cylinder(h = 4, d = 6.5); 
                }
            }
            
            // B. Der große Ausschnitt für die Achse
            cylinder(h = wall_thickness + 10, d = axis_cutout_dia, center = false);
        }

    // C. Befestigungslöcher für den Tisch (in der Basis)
    translate([motor_width/2, -base_length/2, -1]) {
        // Zwei Löcher in der Basisplatte
        translate([-12, 0, 0]) cylinder(h = wall_thickness + 5, d = mount_hole_dia);
        translate([12, 0, 0]) cylinder(h = wall_thickness + 5, d = mount_hole_dia);
    }
    
    translate([motor_width / 2 - axis_cutout_dia / 2, -0.5, motor_width / 2])
    cube([axis_cutout_dia, wall_thickness + 1, axis_cutout_dia]);
}

// Hilfsmodul für die Dreiecks-Verstärkungen
module add_gusset(x_pos) {
    translate([x_pos + wall_thickness - 2, 0, wall_thickness])
    rotate([0, -90, 0])
    //rotate([0,0,90])
    linear_extrude(height = wall_thickness - 2)
    polygon(points=[[0,0], [0, -base_length], [motor_width*0.6, 0]]);
}