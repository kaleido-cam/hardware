// --- 1. Global Parameters ---
$fn = 100; // Resolution

// --- Part Dimensions ---
inner_diam = 27;            // The core constraint: Inner diameter for cylindrical object
wall_thickness_top = 6;     // Thickness of the leg at the top (increased for strength)
wall_thickness_tip = 2;     // Thickness of the leg at the bottom tip
leg_length = 45;            // Length of the legs
taper_body_height = 38;     // Height of the top solid part
top_body_narrow_diam = 25;  // Diameter at the very top of the object

// --- Zip Tie Parameters ---
zip_tie_width = 5;          // Height of the groove
zip_tie_pos_from_bottom = 5;// Position from the tip
zip_tie_safety_wall = 1.6;  // MINIMUM wall thickness to keep behind the zip tie (prevents holes)

// --- Motor Shaft ---
shaft_diam = 5.5;
shaft_flat = 4.5;
shaft_tolerance = 0.2;


// --- Calculated Variables ---
// We calculate outer diameters based on the inner diameter + wall thickness
leg_top_outer_d = inner_diam + (2 * wall_thickness_top);
leg_tip_outer_d = inner_diam + (2 * wall_thickness_tip);


// --- 2. Modules ---

module d_shaft_cutout() {
    // This creates the shape we REMOVE for the motor shaft
    final_d = shaft_diam + shaft_tolerance;
    final_flat = shaft_flat + shaft_tolerance;
    
    translate([0,0,-1]) // Cut slightly below to ensure clear opening
        intersection() {
            cylinder(h = taper_body_height + 20, d = final_d);
            
            // The Box for the D-shape
            translate([0, -final_d/2 + final_flat/2, (taper_body_height+20)/2])
                cube([final_d + 2, final_flat, taper_body_height + 20], center = true);
        }
}

// --- 3. Main Assembly ---

union() {
    
    // PART A: The Upper Tapered Body
    difference() {
        // Main solid body
        cylinder(h = taper_body_height, d1 = leg_top_outer_d, d2 = top_body_narrow_diam);
        
        // Remove the motor shaft hole
        d_shaft_cutout();
    }

    // PART B: The Legs (Spikes)
    // We move this up by 0.1mm to OVERLAP with Part A, ensuring a solid fused object
    translate([0, 0, -leg_length + 0.1]) { 
        difference() {
            
            // 1. The Base Cone (Hollowed out)
            difference() {
                // The outer shape of the legs
                cylinder(h = leg_length, d1 = leg_tip_outer_d, d2 = leg_top_outer_d);
                
                // The inner hole (27mm)
                // Extended -1 to length+1 to ensure clean cut top and bottom
                translate([0,0,-1])
                    cylinder(h = leg_length + 2, d = inner_diam);
            }

            // 2. The 4 Slots (Gaps between legs)
            for(i = [0 : 90 : 270]) {
                rotate([0, 0, i + 45])
                    translate([0, 0, leg_length/2])
                        // Make these cubes large to ensure they cut cleanly
                        cube([leg_top_outer_d + 10, 12, leg_length + 10], center=true);
            }
            
            // 3. The Zip Tie Dents (Fixed Logic)
            translate([0, 0, zip_tie_pos_from_bottom]) {
                difference() {
                    // Create a large ring to act as the cutter
                    cylinder(h = zip_tie_width, d = leg_top_outer_d + 25); // Big outer limit
                    
                    // The inner limit of the cutter. 
                    // Instead of defining cut depth, we define REMAINING wall.
                    // This guarantees the leg is never severed.
                    cylinder(h = zip_tie_width, d = inner_diam + (2 * zip_tie_safety_wall));
                }
            }
        }
    }
}