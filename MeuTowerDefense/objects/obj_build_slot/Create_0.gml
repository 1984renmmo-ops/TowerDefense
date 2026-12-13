occupied = false;
building = noone;
canShoot = true;

checaOcupado = function()
{
    var _hover = position_meeting(mouse_x, mouse_y, id);
    var _click = mouse_check_button_pressed(mb_left);
    if (_hover) && (_click) && !occupied
    {
        if instance_exists(obj_game_manager) obj_game_manager.selected_slot = id;
    }
    
    if !instance_exists(building)
    {
        occupied = false;
    }
}