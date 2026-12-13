// Inherit the parent event
event_inherited();

//Variáveis de tiro
timer_fire = 60;
tempo_fire =  timer_fire;
damage = 30;
turn_speed = 3;

total_invested = obj_game_manager.tower_cost[1];
upgrade_cost = [30, 40, 50];

//Variáveis especiais do tiro
slow_duration = 90;
slow_amount = .5;

baseSprite = spr_tower_base_heavy;