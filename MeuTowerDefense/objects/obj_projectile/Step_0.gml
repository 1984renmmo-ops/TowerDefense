checkOwner();

if (instance_exists(obj_game_manager))
{ 
    if !obj_game_manager.gamePaused
    {
        bulletCollision();
        speed = bulletSpeed;
    }
    else {
    	speed = 0;
    }
}