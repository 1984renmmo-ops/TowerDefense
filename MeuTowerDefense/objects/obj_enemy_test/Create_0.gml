//Variáveis
damage = 10;
hp = 30;
coin_reward = 10; // Quantas moedas ele dropa

//Variáveis de velocidade
enemySpeed = 1;
slow_duration = 0;
slow_amount = 0; //Fator da lentidão aplicada pela torre de controle 

lifeCheck = function()
{
    if hp <= 0
    {
        if instance_exists(obj_game_manager)
        {
            obj_game_manager.coins += coin_reward;
        }
        instance_destroy();
    }
}

//Meu caminho
path_start(pth_route_01, 1, path_action_stop, true);