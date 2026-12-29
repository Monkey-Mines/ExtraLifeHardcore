$dialog show @s { \
  "type":"minecraft:multi_action", \
  "title":{"text":"Hearts Menu","color":"aqua"}, \
  "columns":1, \
  "inputs":[{"type":"minecraft:number_range","key":"hearts","label":{"text":"Hearts","color":"red"},"start":1,"end":20,"step":1,"initial":$(val)}], \
  "actions":[{"label":{"text":"Set Hearts","color":"green","bold":true},"action":{"type":"dynamic/run_command","template":"trigger z_elhc_i_hearts set $(dollar)(hearts)"}}], \
  "exit_action":{"label":{"text":"← Back","color":"light_purple"},"action":{"type":"show_dialog","dialog":"elhc:main_menu"}} \
}