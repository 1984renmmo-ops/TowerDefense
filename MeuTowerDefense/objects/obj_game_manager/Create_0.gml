//Estado
gamePaused = false;

//Variáveis da economia
coins = 25;
refund_rate = .6; //Quanto tu ganha de volta ao vender algo
//Selecionando os slots pra construir
selected_slot   = noone;
//Selecionando as torres pra melhorar
selected_tower  = noone;

//Definindo as torres
tower_sprites = [spr_tower_base_fast, spr_tower_base_heavy, spr_tower_base_control];
tower_objects = [obj_tower_fast, obj_tower_heavy, obj_tower_control];
tower_cost = [25, 25, 25];

pauseGame = function()
{
    if keyboard_check_pressed(vk_escape)
    {
        gamePaused = !gamePaused;
    }
}

//PEGAR UM PONTO NA TELA E DESENHAR NA GUI:
function room_to_gui_x(_x, _view = 0) {
    var _cam = view_camera[_view];
    var _cam_x = camera_get_view_x(_cam);
    var _cam_w = camera_get_view_width(_cam);
    return (_x - _cam_x) * (display_get_gui_width() / _cam_w);
}
function room_to_gui_y(_y, _view = 0) {
    var _cam = view_camera[_view];
    var _cam_y = camera_get_view_y(_cam);
    var _cam_h = camera_get_view_height(_cam);
    return (_y - _cam_y) * (display_get_gui_height() / _cam_h);
}

drawSlotGUI = function()
{
    if selected_slot != noone
    {
        var _slot_x = selected_slot.x;
        var _slot_y = selected_slot.y;
        
        for (var i = 0; i<3 ; i++)
        { 
            var _x = room_to_gui_x(_slot_x) + i *70;
            var _y = room_to_gui_y(_slot_y) - 50;
            var margin = 30;
            
            //Desenhando o retangulo
            draw_rectangle_colour(_x - margin, _y - margin, _x + margin, _y + margin, c_gray, c_gray, c_gray, c_gray ,0);
            //Desenhando minhas info
            draw_sprite(tower_sprites[i], 1, _x, _y);
            draw_text(_x, _y-30, tower_cost[i]);
            
            var _mouse_x = device_mouse_x_to_gui(0);
            var _mouse_y = device_mouse_y_to_gui(0);
            var _mb_Left = mouse_check_button_pressed(mb_left);
            if point_in_rectangle(_mouse_x, _mouse_y, _x - margin, _y - margin, _x + margin, _y + margin)
            {
                if _mb_Left && (coins >= tower_cost[i]) && selected_slot != noone
                {
                    selected_slot.occupied = true;
                    selected_slot.building = instance_create_layer(_slot_x, _slot_y, "Towers", tower_objects[i]);
                    selected_slot = noone;
                    coins -= tower_cost[i];
                }
            }
        }
    }
}

drawTowerGUI = function()
{
    if selected_tower != noone
    {
        var _slot_x = selected_tower.x;
        var _slot_y = selected_tower.y;
        
        var _x = room_to_gui_x(_slot_x) - 50
        var _y = room_to_gui_y(_slot_y) - 50;
        var margin = 30;
        
        //Desenhando o retângulo de venda
        draw_rectangle_colour(_x - margin, _y - margin, _x + margin, _y + margin, c_red, c_red, c_red, c_red, false);
        //Desenhando o retângulo de melhoria
        draw_rectangle_colour(_x - margin + 100, _y - margin, _x + margin + 100, _y + margin, c_green, c_green, c_green,c_green, false);
        
        var _mouse_x = device_mouse_x_to_gui(0);
        var _mouse_y = device_mouse_y_to_gui(0);
        var _mb_Left = mouse_check_button_pressed(mb_left);
        if point_in_rectangle(_mouse_x, _mouse_y, _x - margin, _y - margin, _x + margin, _y + margin)
        {
            if _mb_Left
            {
                coins+=selected_tower.total_invested * refund_rate; 
                instance_destroy(selected_tower);
                selected_tower = noone;
            }
        }
        if point_in_rectangle(_mouse_x, _mouse_y, _x - margin + 100, _y - margin, _x + margin + 100, _y + margin)
        {
            if _mb_Left && coins >= selected_tower.upgrade_cost[selected_tower.level-1]
            {
                coins -= selected_tower.upgrade_cost[selected_tower.level-1];
                selected_tower.total_invested += selected_tower.upgrade_cost[selected_tower.level-1];
                selected_tower.level ++;
            }
        }
    }
}