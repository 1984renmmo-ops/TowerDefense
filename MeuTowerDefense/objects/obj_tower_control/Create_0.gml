// Inherit the parent event
event_inherited();

//Variáveis de tiro
timer_fire = 120;
tempo_fire =  timer_fire;
damage = 10;
turn_speed = 10;
range = 40;

total_invested = obj_game_manager.tower_cost[2];
upgrade_cost = [30, 40, 50];

//Variáveis especiais
slow_duration = 180;
slow_amount = 0.5;

baseSprite = spr_tower_base_control;