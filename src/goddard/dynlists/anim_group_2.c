#include "pc/rom_assets.h"
#include <PR/ultratypes.h>

#include "macros.h"
#include "animdata.h"
#include "../gd_types.h"

ROM_ASSET_LOAD_ANIM_2D(animdata_mario_ear_right_1, 0x00292f50, 4920, 0x00000000, 4920, 3);

struct AnimDataInfo anim_mario_ear_right[] = {
    { ARRAY_COUNT(animdata_mario_ear_right_1), GD_ANIM_ROT3S, animdata_mario_ear_right_1 },
    { 0, GD_ANIM_EMPTY, NULL },
    END_ANIMDATA_INFO_ARR,
};

ROM_ASSET_LOAD_ANIM_2D(animdata_mario_nose_1, 0x002942ac, 4920, 0x00000000, 4920, 3);

ROM_ASSET_LOAD_ANIM_2D(animdata_mario_nose_2, 0x002955e4, 996, 0x00000000, 996, 3);

struct AnimDataInfo anim_mario_nose[] = {
    { ARRAY_COUNT(animdata_mario_nose_1), GD_ANIM_ROT3S, animdata_mario_nose_1 },
    { ARRAY_COUNT(animdata_mario_nose_2), GD_ANIM_ROT3S, animdata_mario_nose_2 },
    END_ANIMDATA_INFO_ARR,
};

ROM_ASSET_LOAD_ANIM_2D(animdata_mario_lips_5_1, 0x002959ec, 4920, 0x00000000, 4920, 3);

ROM_ASSET_LOAD_ANIM_2D(animdata_mario_lips_5_2, 0x00296d24, 996, 0x00000000, 996, 3);

struct AnimDataInfo anim_mario_lips_5[] = {
    { ARRAY_COUNT(animdata_mario_lips_5_1), GD_ANIM_ROT3S, animdata_mario_lips_5_1 },
    { ARRAY_COUNT(animdata_mario_lips_5_2), GD_ANIM_ROT3S, animdata_mario_lips_5_2 },
    END_ANIMDATA_INFO_ARR,
};

ROM_ASSET_LOAD_ANIM_2D(animdata_mario_lip_6_1, 0x0029712c, 4920, 0x00000000, 4920, 3);

ROM_ASSET_LOAD_ANIM_2D(animdata_mario_lip_6_2, 0x00298464, 996, 0x00000000, 996, 3);

struct AnimDataInfo anim_mario_lips_6[] = {
    { ARRAY_COUNT(animdata_mario_lip_6_1), GD_ANIM_ROT3S, animdata_mario_lip_6_1 },
    { ARRAY_COUNT(animdata_mario_lip_6_2), GD_ANIM_ROT3S, animdata_mario_lip_6_2 },
    END_ANIMDATA_INFO_ARR,
};

ROM_ASSET_LOAD_ANIM_2D(animdata_mario_eyelid_left_1, 0x0029886c, 4920, 0x00000000, 4920, 3);

ROM_ASSET_LOAD_ANIM_2D(animdata_mario_eyelid_left_2, 0x00299ba4, 996, 0x00000000, 996, 3);

struct AnimDataInfo anim_mario_eyelid_left[] = {
    { ARRAY_COUNT(animdata_mario_eyelid_left_1), GD_ANIM_ROT3S, animdata_mario_eyelid_left_1 },
    { ARRAY_COUNT(animdata_mario_eyelid_left_2), GD_ANIM_ROT3S, animdata_mario_eyelid_left_2 },
    END_ANIMDATA_INFO_ARR,
};

ROM_ASSET_LOAD_ANIM_2D(animdata_mario_eyelid_right_1, 0x00299fac, 4920, 0x00000000, 4920, 3);

ROM_ASSET_LOAD_ANIM_2D(animdata_mario_eyelid_right_2, 0x0029b2e4, 996, 0x00000000, 996, 3);

struct AnimDataInfo anim_mario_eyelid_right[] = {
    { ARRAY_COUNT(animdata_mario_eyelid_right_1), GD_ANIM_ROT3S, animdata_mario_eyelid_right_1 },
    { ARRAY_COUNT(animdata_mario_eyelid_right_2), GD_ANIM_ROT3S, animdata_mario_eyelid_right_2 },
    END_ANIMDATA_INFO_ARR,
};

ROM_ASSET_LOAD_ANIM_2D(animdata_mario_intro_1, 0x0029b6ec, 9840, 0x00000000, 9840, 6);

ROM_ASSET_LOAD_ANIM_2D(animdata_mario_intro_2, 0x0029dd5c, 1992, 0x00000000, 1992, 6);

struct AnimDataInfo anim_mario_intro[] = {
    { ARRAY_COUNT(animdata_mario_intro_1), GD_ANIM_ROT3S_POS3S, animdata_mario_intro_1 },
    { ARRAY_COUNT(animdata_mario_intro_2), GD_ANIM_ROT3S_POS3S, animdata_mario_intro_2 },
    END_ANIMDATA_INFO_ARR,
};

ROM_ASSET_LOAD_ANIM_2D(animdata_silver_star_1, 0x0029e548, 9840, 0x00000000, 9840, 6);

ROM_ASSET_LOAD_ANIM_2D(animdata_silver_star_2, 0x002a0bb8, 1992, 0x00000000, 1992, 6);

struct AnimDataInfo anim_silver_star[] = {
    { ARRAY_COUNT(animdata_silver_star_1), GD_ANIM_ROT3S_POS3S, animdata_silver_star_1 },
    { ARRAY_COUNT(animdata_silver_star_2), GD_ANIM_ROT3S_POS3S, animdata_silver_star_2 },
    END_ANIMDATA_INFO_ARR,
};

ROM_ASSET_LOAD_ANIM_2D(animdata_red_star_1, 0x002a13a4, 9840, 0x00000000, 9840, 6);

ROM_ASSET_LOAD_ANIM_2D(animdata_red_star_2, 0x002a3a14, 1992, 0x00000000, 1992, 6);

struct AnimDataInfo anim_red_star[] = {
    { ARRAY_COUNT(animdata_red_star_1), GD_ANIM_ROT3S_POS3S, animdata_red_star_1 },
    { ARRAY_COUNT(animdata_red_star_2), GD_ANIM_ROT3S_POS3S, animdata_red_star_2 },
    END_ANIMDATA_INFO_ARR,
};
