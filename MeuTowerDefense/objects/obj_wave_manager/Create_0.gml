//Variáveis de inicialização
wave_current = 0;
wave_active = false;
wave_bonus = 25;

enemies_to_spawn = 0;
spawn_timer = game_get_speed(gamespeed_fps);
spawn_tempo = spawn_timer;

waveManager = function()
{
    if wave_active = false
    {
        if keyboard_check_pressed(vk_space) 
        {
            wave_active = true;
            wave_current ++;
            enemies_to_spawn = 5;
            spawn_timer = 0;
        }
    }
    else 
    { //SE A WAVE ESTIVER ATIVA
        if enemies_to_spawn > 0 //SPAWNANDO MEUS BICHINHO
        {
            spawn_timer --;
            if spawn_timer <= 0
            {
                spawn_timer = spawn_tempo
                instance_create_layer(x, y, "Enemies", obj_enemy_test);
                enemies_to_spawn --;
            }
        }
        
        if enemies_to_spawn <= 0 && !instance_exists(obj_enemy_test) // SE JÁ SPAWNOU TUDO E NAO TEM MAIS BICHO NA TELA 
        { 
            wave_active = false;
            obj_game_manager.coins += wave_bonus;
        }
   }
}