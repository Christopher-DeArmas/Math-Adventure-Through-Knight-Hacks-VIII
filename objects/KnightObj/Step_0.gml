//World Movement
vspd+=.3;
hspd=0;

//Left/Right Movement
if(keyboard_check(vk_left)||keyboard_check(ord("A")))
{
	image_xscale=-2.75;
	hspd=-moveSpeed;
}
if(keyboard_check(vk_right)||keyboard_check(ord("D")))
{
	image_xscale=2.75;
	hspd=+moveSpeed;
}

//Jumping
if(Plus.doubleJump)
{
	if(place_meeting(x, y + 1, Beams)) 
	{
		while(!place_meeting(x, y + 1, Beams))
		{
			y += sign(vspd);
		}
		vspd = 0;
		currentJumps = 0; 
	}
	if(keyboard_check_pressed(vk_up)||keyboard_check_pressed(ord("W")))
	{ 
		if (currentJumps < maxJumps) 
		{
			vspd = jumpSpeed;
			currentJumps++;
		}
	}
}else
{
	if(place_meeting(x,y+vspd, Beams))
	{
		vspd=0;
		if(keyboard_check_pressed(vk_up)||keyboard_check_pressed(ord("W")))
		{
			vspd = jumpSpeed;
		}
	}
}

//Floor Collision
move_and_collide(hspd,vspd,Beams);

if(Subtract.dashAbility)
{
	if (keyboard_check_pressed(vk_space) && canDash)
    {
        isDashing = true;
        dashTimer = dashDuration;
        canDash = false;
        dashCooldownTimer = dashCooldown;
        dashDirection = sign(hspd);
    }
    if (isDashing)
    {
        dashTimer--;
        if (dashTimer <= 0)
        {
            isDashing = false;
            hspd = 0;
            vspd = 0; 
        }
    }
    if (!canDash)
    {
        dashCooldownTimer--;
        if (dashCooldownTimer <= 0)
        {
            canDash = true;
        }
    }
	if (isDashing)
    {
        hspd = dashDirection * dashSpeed;
        vspd = 0; 
    }
    if (place_meeting(x + hspd, y, Beams)) 
    {
        while (!place_meeting(x + sign(hspd), y, Beams))
        {
            x += sign(hspd);
        }
        hspd = 0;
        if (isDashing)
        {
            isDashing = false;
            dashTimer = 0;
        }
    }
	x+=hspd;
}

if(Divide.destroy){
	instance_destroy(inst_3E1CD7BD);
}

if(Multiply.create){
	Six.visible = true;
	Seven.visible = true;
	Multiply.create=false;
}

if(place_meeting(x,y,DeathWall))
{
	room_restart();
}