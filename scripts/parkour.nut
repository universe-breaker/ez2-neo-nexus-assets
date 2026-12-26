 
local CHECK_DISTANCE = 48
// Check up to 48 hammer units in front of the player

local forcedjump = false;

local test = player.EyeAngles().x


player.SetContextThink("MovementStuff", function(...) {
	
	local trace = TraceLineComplex(player.EyePosition(), player.EyePosition() + (player.GetEyeForward() * CHECK_DISTANCE), player, MASK_PLAYERSOLID, COLLISION_GROUP_PLAYER_MOVEMENT)

	local entity = trace.Entity()
	
	if (forcedjump)
	{
		player.UnforceButtons(IN.JUMP);
		forcedjump = false;
	}
	
	local ent = Entities.FindByName(null, "!player")
	
  if (player.GetButtons() & IN.SPEED && player.GetButtons() & IN.ATTACK) {
		
		ent.SetSequence(6)
		ent.SetCycle(0.0)
		ent.SetPlaybackRate(1.0)
	
	if (trace.DidHit()) {

	forcedjump = true;
	
	player.ForceButtons(IN.JUMP);
	
	player.SetVelocity(Vector(-test,0,250)); // reminder, Velocity asks for a vector, which means you need to put Vector() in it. - Nicolai
}
  }
  return 0.05
}.bindenv(this), 0.0);
