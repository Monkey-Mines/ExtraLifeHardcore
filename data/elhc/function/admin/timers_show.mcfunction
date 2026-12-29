$dialog show @s { \
  "type":"minecraft:multi_action", \
  "title":{"text":"Timers","color":"aqua"}, \
  "columns":2, \
  "inputs":[ \
    {"type":"minecraft:number_range","key":"revive","label":{"text":"Revive Minutes per Death"},"start":1,"end":10,"step":1,"initial":$(revive)}, \
    {"type":"minecraft:number_range","key":"size","label":{"text":"Size Minutes"},"start":1,"end":60,"step":1,"initial":$(size)} \
  ], \
  "actions":[ \
    {"label":{"text":"Save Revive Time","color":"green"},"action":{"type":"dynamic/run_command","template":"trigger z_elhc_set_revive set $(dollar)(revive)"}}, \
    {"label":{"text":"Save Size Time","color":"green"},"action":{"type":"dynamic/run_command","template":"trigger z_elhc_set_size set $(dollar)(size)"}} \
  ], \
  "exit_action":{"label":{"text":"← Back","color":"light_purple"},"action":{"type":"show_dialog","dialog":"elhc:config"}} \
}