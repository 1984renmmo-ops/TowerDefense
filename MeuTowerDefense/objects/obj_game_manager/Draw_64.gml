draw_text(8, 6, string(coins) + " Moedas");
draw_text(150, 6, string(obj_igloo.hp) + " Vida");
draw_text(250, 6, string(obj_wave_manager.wave_current) + " Wave atual");
draw_text(350, 6, selected_tower);

drawSlotGUI();
drawTowerGUI();

if gamePaused
{
    draw_text(display_get_gui_height()/2, y, "PAUSADO");
}