damage = 10;
bulletSpeed = 0;

owner = noone;

slow_duration = 0;
slow_amount = 0;

bulletCollision = function()
{
    //Colisão com o inimigo
    var _inimigo = instance_place(x, y, obj_enemy_test)
    if _inimigo
    {
        _inimigo.hp -= damage;
        _inimigo.slow_amount = slow_amount;
        _inimigo.slow_duration = slow_duration;
        instance_destroy();
    }
    
    //Colisão com paredes
    var _parede = instance_place(x, y, obj_parede)
    if _parede
    {
        instance_destroy();
    }
}

checkOwner = function()
{
    if owner != noone
    {
       if owner.object_index == obj_tower_control
       {
           slow_duration = obj_tower_control.slow_duration;
           slow_amount = obj_tower_control.slow_amount;
       }
    }
}