if (instance_exists(obj_game_manager))
{ 
    if !obj_game_manager.gamePaused
    {
    update_angle();
    shoots();
    }
}