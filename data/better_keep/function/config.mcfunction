
data modify storage better_keep:tmp dialog set value {\
  "type": "minecraft:multi_action",\
  "title": {\
    "text": "Better Keep - Config"\
  },\
  "body": [],\
  "inputs": [\
    {\
      "type": "minecraft:number_range",\
      "key": "max_xp_back",\
      "label": {\
        "text": "Max xp back"\
      },\
      "start": 0,\
      "end": 1000,\
      "step": 10,\
      "initial": 0\
    },\
    {\
      "type": "minecraft:number_range",\
      "key": "item_back_chance_percent",\
      "label": {\
        "text": "Item back chance (in percent)"\
      },\
      "start": 0,\
      "end": 100,\
      "step": 1,\
      "initial": 0\
    },\
    {\
      "type": "minecraft:number_range",\
      "key": "item_keep_chance_percent",\
      "label": {\
        "text": "Item keep chance (in percent)"\
      },\
      "start": 0,\
      "end": 100,\
      "step": 1,\
      "initial": 0\
    },\
    {\
      "type": "minecraft:number_range",\
      "key": "hotbar_back_chance_percent",\
      "label": {\
        "text": "Hotbar back chance (in percent)"\
      },\
      "start": 0,\
      "end": 100,\
      "step": 1,\
      "initial": 0\
    },\
    {\
      "type": "minecraft:number_range",\
      "key": "hotbar_keep_chance_percent",\
      "label": {\
        "text": "Hotbar keep chance (in percent)"\
      },\
      "start": 0,\
      "end": 100,\
      "step": 1,\
      "initial": 0\
    },\
    {\
      "type": "minecraft:number_range",\
      "key": "armor_back_chance_percent",\
      "label": {\
        "text": "Armor back chance (in percent)"\
      },\
      "start": 0,\
      "end": 100,\
      "step": 1,\
      "initial": 0\
    },\
    {\
      "type": "minecraft:number_range",\
      "key": "armor_keep_chance_percent",\
      "label": {\
        "text": "Armor keep chance (in percent)"\
      },\
      "start": 0,\
      "end": 100,\
      "step": 1,\
      "initial": 0\
    },\
    {\
      "type": "minecraft:number_range",\
      "key": "offhand_hotbar_or_armor",\
      "label": {\
        "text": "Offhand is hotbar (0) or armor (1)"\
      },\
      "start": 0,\
      "end": 1,\
      "step": 1,\
      "initial": 0\
    },\
    {\
      "type": "minecraft:boolean",\
      "key": "drop_head",\
      "label": {\
        "text": "Drop Head"\
      },\
      "initial": false,\
      "on_true": "1",\
      "on_false": "0"\
    }\
  ],\
  "after_action": "close",\
  "pause": false,\
  "columns": 8,\
  "actions": [\
    {\
      "label": {\
        "text": "Save"\
      },\
      "action": {\
        "type": "minecraft:dynamic/run_command",\
        "template": "/function better_keep:config/save {drop_head:$(drop_head),max_xp_back:$(max_xp_back),item_back_chance_percent:$(item_back_chance_percent),item_keep_chance_percent:$(item_keep_chance_percent),hotbar_back_chance_percent:$(hotbar_back_chance_percent),hotbar_keep_chance_percent:$(hotbar_keep_chance_percent),armor_back_chance_percent:$(armor_back_chance_percent),armor_keep_chance_percent:$(armor_keep_chance_percent),offhand_hotbar_or_armor:$(offhand_hotbar_or_armor)}"\
      }\
    }\
  ]\
}


execute store result storage better_keep:tmp dialog.inputs[{"key":"max_xp_back"}].initial int 1 run scoreboard players get max_xp_back bk.settings
execute store result storage better_keep:tmp dialog.inputs[{"key":"item_back_chance_percent"}].initial int 1 run scoreboard players get item_back_chance_percent bk.settings
execute store result storage better_keep:tmp dialog.inputs[{"key":"item_keep_chance_percent"}].initial int 1 run scoreboard players get item_keep_chance_percent bk.settings
execute store result storage better_keep:tmp dialog.inputs[{"key":"hotbar_back_chance_percent"}].initial int 1 run scoreboard players get hotbar_back_chance_percent bk.settings
execute store result storage better_keep:tmp dialog.inputs[{"key":"hotbar_keep_chance_percent"}].initial int 1 run scoreboard players get hotbar_keep_chance_percent bk.settings
execute store result storage better_keep:tmp dialog.inputs[{"key":"armor_back_chance_percent"}].initial int 1 run scoreboard players get armor_back_chance_percent bk.settings
execute store result storage better_keep:tmp dialog.inputs[{"key":"armor_keep_chance_percent"}].initial int 1 run scoreboard players get armor_keep_chance_percent bk.settings
execute store result storage better_keep:tmp dialog.inputs[{"key":"offhand_hotbar_or_armor"}].initial int 1 run scoreboard players get offhand_hotbar_or_armor bk.settings
execute if score drop_head bk.settings matches 0 run data modify storage better_keep:tmp dialog.inputs[{"key":"drop_head"}].initial set value false
execute if score drop_head bk.settings matches 1 run data modify storage better_keep:tmp dialog.inputs[{"key":"drop_head"}].initial set value true


function better_keep:config/show_dialog with storage better_keep:tmp
