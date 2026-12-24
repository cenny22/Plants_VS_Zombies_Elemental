#region BOSS FASE 21 — DRAW

draw_self();

var barra_w = min(680, room_width - 140);
var barra_h = 22;
var bx1 = (room_width * 0.5) - (barra_w * 0.5);
var by1 = 16;
var bx2 = bx1 + barra_w;
var by2 = by1 + barra_h;

var hp_clamp = clamp(hp, 0, hp_maximo);
var proporcao = hp_clamp / hp_maximo;

// Fundo escuro
draw_set_color(c_dkgray);
draw_rectangle(bx1, by1, bx2, by2, false);

// Preenchimento de vida
draw_set_color(c_red);
draw_rectangle(bx1, by1, bx1 + (barra_w * proporcao), by2, false);

// Borda branca
draw_set_color(c_white);
draw_rectangle(bx1, by1, bx2, by2, true);

// 3 divisórias correspondentes às 3 fases (5.500 / 10.000 / 11.000)
var div1_x = bx1 + barra_w * (hp_fase1 / hp_maximo);
var div2_x = bx1 + barra_w * ((hp_fase1 + hp_fase2) / hp_maximo);
var div3_x = bx2;

draw_set_color(c_black);
draw_line_width(div1_x, by1, div1_x, by2, 3);
draw_line_width(div2_x, by1, div2_x, by2, 3);
draw_line_width(div3_x, by1, div3_x, by2, 3);

// Texto central com HP atual e fase
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);
var status_txt = em_tregua ? "TRÉGUA (até -500 HP)" : ("FASE " + string(fase_boss));
draw_text(room_width * 0.5, by1 + (barra_h * 0.5), "BOSS - " + status_txt + " | HP: " + string(ceil(hp_clamp)) + " / " + string(hp_maximo));

draw_set_halign(fa_left);
draw_set_valign(fa_top);

#endregion
