if instance_exists(obj_igloo)
{
    obj_igloo.hp -= damage;
    instance_destroy();
}