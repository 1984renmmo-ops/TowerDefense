if (instance_exists(obj_game_manager))
{ 
    if !obj_game_manager.gamePaused
    {
        lifeCheck();
        if slow_duration > 0
        {
            slow_duration --;
            path_speed = enemySpeed * slow_amount;
        }
        else {
        	path_speed = enemySpeed;
        }
    }
    else {
    	path_speed = 0;
    }
}