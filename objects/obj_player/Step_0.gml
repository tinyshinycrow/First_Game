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


// collisons
if place_meeting(x + xspeed, y, obj_wall) == true {
    xspeed = 0;
} // place_meeting is checking for collision - looking for x position, y position, and object
if place_meeting(x, y + yspeed, obj_wall) == true {
    yspeed = 0;
}

x += xspeed;
// equal to x = x + xspeed;
y += yspeed;
// x and y are built into gamemaker and add the speed to the object
