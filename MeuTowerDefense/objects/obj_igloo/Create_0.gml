//Variáveis do objeto
hp_max = 100;
hp = hp_max;

lifeCheck = function()
{
    if hp <= 0 
    {
        room_restart();
    }
}