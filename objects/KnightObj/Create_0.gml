window_set_size(2560,1440);
vspd = 0; // Vertical speed
hspd = 0; //Horizontal speed
maxJumps=2; //Total jumps allowed
currentJumps=0; //Jumps used
jumpSpeed=-10; //Jump height
moveSpeed=4; //How fast you move
dashSpeed = 20; // Dash length
dashDuration = 10; // Number of steps the dash lasts
dashTimer = 0;
isDashing = false;
canDash = true; // To prevent spamming
dashCooldown = 30; // Cooldown in steps
dashCooldownTimer = 0;
dashDirection=0;

