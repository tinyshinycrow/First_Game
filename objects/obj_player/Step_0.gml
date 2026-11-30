right_key = keyboard_check(vk_right);
left_key = keyboard_check(vk_left);
up_key = keyboard_check(vk_up);
down_key = keyboard_check(vk_down);
//vk_"" is a constant and built into gamemaker

xspeed = (right_key - left_key) * move_speed;
yspeed = (down_key - up_key) * move_speed;
// y-values are reversed in gamemaker
/* pressing right_key sets it to 1, and 1 - 0 is still 1
This is multiplied by move_speed so that move_speed can be changed any time */


// set sprite
mask_index = sprite[DOWN];
// determining where sprite is facing:
// if statement: sprite direction = first key pressed, even if another is held down after
if yspeed == 0 {
    if xspeed > 0 {face = RIGHT};
    if xspeed < 0 {face = LEFT};
    }
// when sprite is facing opposite direction to diagonal movement, will switch to correct direction
if xspeed > 0 && face == LEFT {face = RIGHT};
if xspeed < 0 && face == RIGHT {face = LEFT};

if xspeed == 0 {
    if yspeed > 0 {face = DOWN};
    if yspeed < 0 {face = UP};
    }
if yspeed > 0 && face == UP {face = DOWN};
if yspeed < 0 && face == DOWN {face = UP};
// then game will set to correct player sprite:
sprite_index = sprite[face];


// collisons
if place_meeting(x + xspeed, y, obj_wall) == true {
    xspeed = 0;
} // place_meeting is checking for collision - looking for x position, y position, and object
if place_meeting(x, y + yspeed, obj_wall) == true {
    yspeed = 0;
}

// move the player
x += xspeed;
// equal to x = x + xspeed;
y += yspeed;
// x and y are built into gamemaker and add the speed to the object


//animation
if xspeed == 0 && yspeed == 0 {
    image_index = 0;
}