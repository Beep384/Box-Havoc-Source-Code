speed = 5;
damage = 1;
hp = 5;
flash_timer = 0;
image_blend = c_white;

pt = part_type_create();
ps = part_system_create();
part_system_depth(ps, -1);

part_type_shape(pt, pt_shape_square);
part_type_colour1(pt, c_red);
part_type_size(pt, 0.1, 0.5, -0.01, 0 );
part_type_life(pt, 30, 60);
part_type_speed(pt, 1, 3, -0.05, 0);
part_type_direction(pt, 0, 360, 0, 0);
part_type_gravity(pt, 0.2, 270);