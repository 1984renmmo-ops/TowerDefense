//Variáveis do Target
target = noone;
range = 60;
best_enemy = noone;
best_progress = -1;

//Variáveis da rodada (angulo)
turret_angle = 0;
turn_speed = 15;

//Variáveis do tiro
timer_fire = 30;
tempo_fire = timer_fire;
aim_tolerance = 12;
projectile_speed = 5;
damage = 10;

//Variáveis de economia e meus sprites
total_invested = 0;

baseSprite = spr_tower_base_test;
turretSprite = spr_tower_turret_test;

//Variáveis de level
level = 1;
max_level = 4;

//Variável de colisão
mask_index = spr_tower_base_test;

selectCheck = function()
{
    var _hover = position_meeting(mouse_x, mouse_y, id);
    var _click = mouse_check_button_pressed(mb_left);
    
    if (_hover) && (_click)
    {
        if (instance_exists(obj_game_manager))
        {
            obj_game_manager.selected_tower = id;
        }
    }
}

targetCheck = function()
{
    if target != noone
    {
        //VENDO SE ELE EXISTE E ESTÁ DENTRO DO MEU RANGE
        if instance_exists(target)
        {
            var _distance = point_distance(x, y, target.x, target.y);
            if (_distance > range)
            {
                //Resetando meu alvo
                target = noone;
                best_enemy = noone;
                best_progress = -1;
            }
        }
        else
        {
            target = noone;
        }
    }
    else
    {
        //Pegando um novo alvo
        with (obj_enemy_test)
        {
            var _distance = point_distance(x, y, other.x, other.y)
            if _distance <= other.range
            {
                if path_position > other.best_progress
                {
                    other.best_progress = path_position;
                    other.best_enemy = id;
                }
            }
        }
        target = best_enemy;
        
        //Resetando o angulo da torreta
        var _diff = angle_difference(0, turret_angle);
        _diff = clamp(_diff, -360, turn_speed);
        turret_angle += _diff * .3;
    }
}

targetShoot = function()
{
    if timer_fire >= 0 timer_fire --;
        
    if target != noone && instance_exists(target)
    {
        //Definindo a girada da torreta
        var _dir = point_direction(x, y, target.x, target.y);
        var _diff = angle_difference(_dir, turret_angle);
        _diff = clamp(_diff, -360, turn_speed);
        turret_angle += _diff * .3;
        
        //Atirando com a torreta se estou dentro do range
        var _dir = point_direction(x, y, target.x, target.y);
        var _diff = angle_difference(_dir, turret_angle);
        if abs(_diff <= aim_tolerance) && (timer_fire <= 0)
        {
            timer_fire = tempo_fire;
            var _bullet = instance_create_layer(x, y, "Projectiles", obj_projectile)
            with _bullet
            {
                direction = other.turret_angle;
                bulletSpeed = other.projectile_speed;
                damage = other.damage;
                owner = other.id;
            }
        }
    }
}