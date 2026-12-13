if (instance_exists(obj_game_manager))
{ 
    if !obj_game_manager.gamePaused
    {
        targetCheck();
        targetShoot();
        selectCheck();
    }
}