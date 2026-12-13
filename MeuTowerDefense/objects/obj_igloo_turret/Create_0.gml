timer_tiro = 20
tempo_tiro = timer_tiro;

update_angle = function()
{
    var _dir = point_direction(x, y, mouse_x, mouse_y);
    var _diff = angle_difference(_dir, image_angle);
    
    image_angle += _diff * 0.1;
}

shoots = function()
{
    timer_tiro --;
    
    //Checando se meu mouse está em cima de uma torre ou BUILDSLOT
    var _over_slot = position_meeting(mouse_x, mouse_y, obj_build_slot);
    var _over_tower = position_meeting(mouse_x, mouse_y, obj_tower_parent);
    
    if (_over_slot || _over_tower) && mouse_check_button_pressed(mb_left)
    {
        canShoot = false;
    }
    else if !(_over_slot || _over_tower) && !mouse_check_button(mb_left)
    {
        canShoot = true;
    }
    
    
    
    var _mouseLeft = mouse_check_button(mb_left);
    if (_mouseLeft) && (timer_tiro <= 0) && (canShoot)
    {
        timer_tiro = tempo_tiro;
        var _tiro = instance_create_layer(x, y, "Projectiles", obj_projectile);
        with (_tiro)
        {
            var _range = 1
            direction = other.image_angle + random_range(-_range, _range);
            bulletSpeed = 5;
        }
    }
}