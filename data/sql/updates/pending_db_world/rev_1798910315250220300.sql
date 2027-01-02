-- Black Temple ramp: permanent battle driven by the Black Temple Battle Sensor (22934)
DELETE FROM `creature` WHERE `guid` BETWEEN 75857 AND 75874 AND `id` IN (22857, 22858, 22860, 22934);
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `MovementType`, `VerifiedBuild`, `CreateObject`, `Comment`) VALUES
(75857, 22857, 530, 0, 0, 1, 1, 1, -3617.0244, 396.30508, 33.229755, 6.195631, 34, 0, 0, 71317, 2, 'Black Temple battle: Ravagers, west portal'),
(75858, 22857, 530, 0, 0, 1, 1, 1, -3616.9773, 395.7438, 33.349945, 1.1022801, 34, 0, 0, 71317, 2, 'Black Temple battle: Ravagers, west portal'),
(75859, 22857, 530, 0, 0, 1, 1, 1, -3511.8462, 394.48102, 31.971807, 2.5549927, 34, 0, 0, 71317, 2, 'Black Temple battle: Ravagers, east portal'),
(75860, 22857, 530, 0, 0, 1, 1, 1, -3511.5754, 390.51868, 32.377365, 2.9965978, 34, 0, 0, 71317, 2, 'Black Temple battle: Ravagers, east portal'),
(75861, 22857, 530, 0, 0, 1, 1, 1, -3617.0244, 396.30508, 33.229755, 6.195631, 34, 0, 0, 0, 0, 'Black Temple battle: Ravagers, lower left'),
(75862, 22857, 530, 0, 0, 1, 1, 1, -3616.9773, 395.7438, 33.349945, 1.1022801, 34, 0, 0, 0, 0, 'Black Temple battle: Ravagers, lower left'),
(75863, 22857, 530, 0, 0, 1, 1, 1, -3511.8462, 394.48102, 31.971807, 2.5549927, 34, 0, 0, 0, 0, 'Black Temple battle: Ravagers, lower right'),
(75864, 22857, 530, 0, 0, 1, 1, 1, -3511.5754, 390.51868, 32.377365, 2.9965978, 34, 0, 0, 0, 0, 'Black Temple battle: Ravagers, lower right'),
(75865, 22858, 530, 0, 0, 1, 1, 1, -3559.8657, 373.0895, 32.881382, 1.7057953, 34, 0, 0, 71317, 2, 'Black Temple battle: Assassins, center portal'),
(75866, 22858, 530, 0, 0, 1, 1, 1, -3558.9202, 372.13098, 32.999214, 2.4711051, 34, 0, 0, 71317, 2, 'Black Temple battle: Assassins, center portal'),
(75867, 22858, 530, 0, 0, 1, 1, 1, -3558.2224, 372.32172, 33.0055, 0.9926651, 34, 0, 0, 71317, 2, 'Black Temple battle: Assassins, center portal'),
(75868, 22858, 530, 0, 0, 1, 1, 1, -3558.7979, 370.8353, 33.123848, 1.7140893, 34, 0, 0, 71317, 2, 'Black Temple battle: Assassins and Succubus, left'),
(75869, 22860, 530, 0, 0, 1, 1, 1, -3513.019, 392.10025, 32.221992, 1.9722221, 34, 0, 0, 71317, 2, 'Black Temple battle: Assassins and Succubus, left'),
(75870, 22858, 530, 0, 0, 1, 1, 1, -3513.5918, 392.31326, 32.201042, 1.7976891, 34, 0, 0, 71317, 2, 'Black Temple battle: Assassins and Succubus, left'),
(75871, 22858, 530, 0, 0, 1, 1, 1, -3558.0728, 371.81827, 33.040073, 1.6310264, 34, 0, 0, 71317, 2, 'Black Temple battle: Assassins and Succubus, right'),
(75872, 22860, 530, 0, 0, 1, 1, 1, -3558.6145, 370.58838, 33.149033, 2.3787198, 34, 0, 0, 71317, 2, 'Black Temple battle: Assassins and Succubus, right'),
(75873, 22858, 530, 0, 0, 1, 1, 1, -3558.32, 371.01822, 33.12042, 0.7687766, 34, 0, 0, 71317, 2, 'Black Temple battle: Assassins and Succubus, right'),
(75874, 22934, 530, 0, 0, 1, 1, 0, -3565.6584, 499.16412, 20.329718, 2.5481806, 25, 0, 0, 71317, 1, 'Black Temple battle: controller');

-- Portals the demons step out of, always present
DELETE FROM `creature` WHERE `guid` BETWEEN 75885 AND 75887 AND `id` = 24925;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `MovementType`, `VerifiedBuild`, `CreateObject`, `Comment`) VALUES
(75885, 24925, 530, 0, 0, 1, 1, 0, -3618.6396, 396.1245, 33.135548, 0.034907, 120, 0, 0, 71317, 1, 'Black Temple battle: west portal'),
(75886, 24925, 530, 0, 0, 1, 1, 0, -3560.608, 372.6144, 32.783566, 1.570796, 120, 0, 0, 71317, 1, 'Black Temple battle: center portal'),
(75887, 24925, 530, 0, 0, 1, 1, 0, -3500.6243, 395.19693, 32.885006, 3.054326, 120, 0, 0, 71317, 1, 'Black Temple battle: east portal');
-- Every sniffed portal uses display 22742
UPDATE `creature_template_model` SET `Probability` = 0 WHERE `CreatureID` = 24925 AND `Idx` IN (0, 1);

-- The sensor toggles the demons and the Illidari Dreadlord (29059), they are absent while Doomwalker is alive
DELETE FROM `spawn_group_template` WHERE `groupId` = 107;
INSERT INTO `spawn_group_template` (`groupId`, `groupName`, `groupFlags`) VALUES
(107, 'Black Temple - Ramp Battle Demons', 4);
DELETE FROM `spawn_group` WHERE `groupId` = 107;
INSERT INTO `spawn_group` (`groupId`, `spawnType`, `spawnId`) VALUES
(107, 0, 75857),
(107, 0, 75858),
(107, 0, 75859),
(107, 0, 75860),
(107, 0, 75861),
(107, 0, 75862),
(107, 0, 75863),
(107, 0, 75864),
(107, 0, 75865),
(107, 0, 75866),
(107, 0, 75867),
(107, 0, 75868),
(107, 0, 75869),
(107, 0, 75870),
(107, 0, 75871),
(107, 0, 75872),
(107, 0, 75873),
(107, 0, 29059);

DELETE FROM `creature_formations` WHERE `memberGUID` BETWEEN 75857 AND 75873;
INSERT INTO `creature_formations` (`leaderGUID`, `memberGUID`, `dist`, `angle`, `groupAI`, `point_1`, `point_2`) VALUES
(75857, 75857, 0, 0, 515, 0, 0),
(75857, 75858, 9.5, 90, 515, 0, 0),
(75859, 75859, 0, 0, 515, 0, 0),
(75859, 75860, 9, 90, 515, 0, 0),
(75861, 75861, 0, 0, 515, 0, 0),
(75861, 75862, 18, 90, 515, 0, 0),
(75863, 75863, 0, 0, 515, 0, 0),
(75863, 75864, 10, 90, 515, 0, 0),
(75865, 75865, 0, 0, 515, 0, 0),
(75865, 75866, 6, 90, 515, 0, 0),
(75865, 75867, 6, 270, 515, 0, 0),
(75868, 75868, 0, 0, 515, 0, 0),
(75868, 75869, 5.3, 90, 515, 0, 0),
(75868, 75870, 6.7, 270, 515, 0, 0),
(75871, 75871, 0, 0, 515, 0, 0),
(75871, 75872, 6, 90, 515, 0, 0),
(75871, 75873, 6, 270, 515, 0, 0);

-- <leader guid>0: portal to waiting spot, <leader guid>1: charge down the ramp
DELETE FROM `waypoint_data` WHERE `id` IN (758570, 758571, 758590, 758591, 758610, 758611, 758630, 758631, 758650, 758651, 758680, 758681, 758710, 758711);
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `delay`, `smoothTransition`, `move_type`) VALUES
(758570, 1, -3605.6, 395.3, 32.6, NULL, 0, 0, 0),
(758570, 2, -3592.85, 402.34, 32.38, 1.32645, 1, 0, 0),
(758571, 1, -3570.02, 401.79, 30.29, NULL, 0, 1, 1),
(758571, 2, -3570.47, 432.55, 27.63, NULL, 0, 1, 1),
(758571, 3, -3564.43, 449.49, 25.67, NULL, 0, 1, 1),
(758571, 4, -3561.26, 472.4, 23.22, NULL, 8500, 1, 1),
(758571, 5, -3558.36, 518.41, 18.48, NULL, 0, 1, 1),
(758571, 6, -3559.15, 552.03, 14.54, NULL, 0, 1, 1),
(758590, 1, -3518.4, 403.2, 31.3, 1.867502, 1, 0, 0),
(758591, 1, -3548.6, 404.62, 30.54, NULL, 0, 1, 1),
(758591, 2, -3562.11, 410.5, 29.32, NULL, 0, 1, 1),
(758591, 3, -3570.27, 417.49, 28.88, NULL, 0, 1, 1),
(758591, 4, -3570.47, 432.55, 27.63, NULL, 0, 1, 1),
(758591, 5, -3564.43, 449.49, 25.67, NULL, 0, 1, 1),
(758591, 6, -3561.26, 472.4, 23.22, NULL, 0, 1, 1),
(758610, 1, -3607.7, 394.3, 32.8, NULL, 0, 0, 0),
(758610, 2, -3590.9, 403.1, 32.3, NULL, 0, 0, 0),
(758610, 3, -3570.1, 400.4, 30.4, NULL, 0, 0, 0),
(758610, 4, -3571.2, 425.3, 28.3, NULL, 0, 0, 0),
(758610, 5, -3578.73, 435.74, 27.84, NULL, 0, 0, 0),
(758610, 6, -3576.68, 446.36, 27.25, NULL, 0, 0, 0),
(758611, 1, -3564.37, 480.29, 22.46, NULL, 0, 1, 1),
(758630, 1, -3523.4, 398.0, 31.6, NULL, 0, 0, 0),
(758630, 2, -3535.7, 403.6, 31.8, NULL, 0, 0, 0),
(758630, 3, -3541.4, 411.8, 30.7, NULL, 0, 0, 0),
(758630, 4, -3539.02, 428.96, 29.17, NULL, 0, 0, 0),
(758630, 5, -3540.28, 447.91, 26.85, NULL, 0, 0, 0),
(758631, 1, -3573.94, 461.89, 24.67, NULL, 0, 1, 1),
(758631, 2, -3568.82, 481.61, 22.49, NULL, 0, 1, 1),
(758650, 1, -3560.5, 386.4, 31.5, NULL, 0, 0, 0),
(758650, 2, -3559.58, 403.02, 29.92, NULL, 0, 0, 0),
(758651, 1, -3571.28, 423.6, 28.42, NULL, 0, 1, 1),
(758651, 2, -3567.08, 439.84, 26.8, NULL, 0, 1, 1),
(758651, 3, -3565.53, 459.53, 24.61, NULL, 0, 1, 1),
(758651, 4, -3563.99, 482.78, 22.31, NULL, 0, 1, 1),
(758680, 1, -3560.9, 385.2, 31.6, NULL, 0, 0, 0),
(758680, 2, -3562.6, 398.4, 30.3, NULL, 0, 0, 0),
(758680, 3, -3569.16, 416.97, 28.9, NULL, 0, 0, 0),
(758680, 4, -3584.52, 428.8, 29.28, 1.361357, 1, 0, 0),
(758681, 1, -3566.64, 454.94, 25.23, NULL, 0, 1, 1),
(758681, 2, -3564.37, 480.29, 22.46, NULL, 0, 1, 1),
(758710, 1, -3559.7, 398.9, 30.3, NULL, 0, 0, 0),
(758710, 2, -3545.94, 408.5, 30.25, NULL, 0, 0, 0),
(758710, 3, -3532.95, 430.07, 29.37, NULL, 0, 0, 0),
(758710, 4, -3532.91, 434.51, 28.64, NULL, 0, 0, 0),
(758711, 1, -3551.37, 448.26, 25.83, NULL, 0, 1, 1),
(758711, 2, -3561.04, 457.13, 24.69, NULL, 0, 1, 1),
(758711, 3, -3564.37, 480.29, 22.46, NULL, 0, 1, 1);

UPDATE `creature_template` SET `ScriptName` = 'npc_bt_battle_sensor' WHERE `entry` = 22934;
UPDATE `creature_template` SET `AIName` = 'SmartAI', `flags_extra` = `flags_extra` | 0x08000000 WHERE `entry` IN (22857, 22858);
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 22860;
-- Start Attacking: the ramp is too steep for the 3 yd height limit of the aggro range
-- A creature only respawns once its corpse is gone: short corpse delays let demons return after the sniffed 34 seconds and defenders after their 25
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (22857, 22858, 22859, 22860, 22861, 22863, -75857, -75859, -75861, -75863, -75865, -75868, -75871);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param6`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(22857, 0, 0, 0, 0, 0, 100, 0, 2000, 4000, 10000, 12000, 0, 0, 11, 15496, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Illidari Ravager - In Combat - Cast \'Cleave\''),
(22857, 0, 1, 0, 13, 0, 100, 0, 20000, 25000, 0, 0, 0, 0, 11, 32009, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Illidari Ravager - On Victim Casting - Cast \'Cutdown\''),
(22857, 0, 2, 0, 0, 0, 100, 0, 1000, 20000, 30000, 30000, 0, 0, 11, 16244, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Illidari Ravager - In Combat - Cast \'Demoralizing Shout\''),
(22857, 0, 10, 0, 11, 0, 100, 0, 0, 0, 0, 0, 0, 0, 116, 30, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Illidari Ravager - On Respawn - Set Corpse Delay'),
(22858, 0, 0, 0, 0, 0, 100, 0, 400, 6600, 8000, 27000, 0, 0, 11, 14873, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Shadowhoof Assassin - In Combat - Cast \'Sinister Strike\''),
(22858, 0, 1, 0, 0, 0, 100, 0, 2400, 9800, 8000, 35000, 0, 0, 11, 37577, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Shadowhoof Assassin - In Combat - Cast \'Debilitating Strike\''),
(22858, 0, 2, 0, 0, 0, 100, 0, 2400, 11400, 8000, 23000, 0, 0, 11, 37578, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Shadowhoof Assassin - In Combat - Cast \'Debilitating Poison\''),
(22858, 0, 10, 0, 11, 0, 100, 0, 0, 0, 0, 0, 0, 0, 116, 30, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Shadowhoof Assassin - On Respawn - Set Corpse Delay'),
(22859, 0, 0, 0, 4, 0, 100, 1, 0, 0, 0, 0, 0, 0, 11, 13338, 32, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Shadowhoof Summoner - On Aggro - Cast \'13338\' (No Repeat)'),
(22859, 0, 1, 0, 0, 0, 100, 0, 2500, 4000, 8500, 10000, 0, 0, 11, 38386, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Shadowhoof Summoner - In Combat - Cast \'38386\''),
(22859, 0, 2, 0, 1, 0, 100, 0, 2000, 2000, 34000, 34000, 0, 0, 11, 39550, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Shadowhoof Summoner - Out of Combat - Cast \'Arcane Channeling\''),
(22860, 0, 0, 0, 0, 0, 100, 0, 0, 8600, 12400, 16200, 0, 0, 11, 32202, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Illidari Succubus - In Combat - Cast \'Lash of Pain\''),
(22860, 0, 1, 0, 0, 0, 100, 0, 2100, 13500, 11500, 16300, 0, 0, 11, 31865, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Illidari Succubus - In Combat - Cast \'Seduction\''),
(22860, 0, 10, 0, 11, 0, 100, 0, 0, 0, 0, 0, 0, 0, 116, 30, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Illidari Succubus - On Respawn - Set Corpse Delay'),
(22861, 0, 0, 0, 4, 0, 30, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Lightsworn Vindicator - On Aggro - Say Line 0'),
(22861, 0, 1, 0, 0, 0, 100, 0, 2000, 4000, 10000, 12000, 0, 0, 11, 33632, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Lightsworn Vindicator - In Combat - Cast \'Exorcism\''),
(22861, 0, 2, 0, 0, 0, 100, 0, 10000, 15000, 60000, 62000, 0, 0, 11, 13005, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Lightsworn Vindicator - In Combat - Cast \'Hammer of Justice\''),
(22861, 0, 3, 0, 38, 0, 100, 0, 3, 33, 0, 0, 0, 0, 49, 0, 0, 0, 0, 0, 0, 19, 22857, 30, 0, 0, 0, 0, 0, 0, 'Lightsworn Vindicator - On Data Set 3 33 - Start Attacking'),
(22861, 0, 4, 0, 14, 0, 100, 0, 1, 20, 12000, 18000, 0, 0, 11, 13952, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, 'Lightsworn Vindicator - On Friendly Unit Missing 1 Health - Cast \'Holy Light\''),
(22861, 0, 5, 0, 14, 0, 100, 0, 1, 20, 30000, 45000, 0, 0, 11, 13903, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 0, 'Lightsworn Vindicator - On Friendly Unit Missing 1 Health - Cast \'Seal of Sacrifice\''),
(22861, 0, 6, 0, 11, 0, 100, 0, 0, 0, 0, 0, 0, 0, 116, 20, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Lightsworn Vindicator - On Respawn - Set Corpse Delay'),
(22861, 0, 7, 0, 4, 0, 100, 0, 0, 0, 0, 0, 0, 0, 39, 30, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Lightsworn Vindicator - On Aggro - Call For Help'),
(22863, 0, 0, 0, 4, 0, 30, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Seasoned Magister - On Aggro - Say Line 0'),
(22863, 0, 1, 0, 0, 0, 100, 0, 0, 0, 3000, 3000, 0, 0, 11, 9053, 64, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Seasoned Magister - In Combat - Cast \'Fireball\''),
(22863, 0, 2, 0, 38, 0, 100, 0, 3, 33, 0, 0, 0, 0, 49, 0, 0, 0, 0, 0, 0, 19, 22857, 30, 0, 0, 0, 0, 0, 0, 'Seasoned Magister - On Data Set 3 33 - Start Attacking'),
(22863, 0, 3, 0, 11, 0, 100, 0, 0, 0, 0, 0, 0, 0, 116, 20, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Seasoned Magister - On Respawn - Set Corpse Delay'),
(-75857, 0, 1000, 0, 11, 0, 100, 0, 0, 0, 0, 0, 0, 0, 232, 758570, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Illidari Ravager (GUID 75857) - On Respawn - Start Path 758570'),
(-75857, 0, 1001, 0, 72, 0, 100, 0, 1, 0, 0, 0, 0, 0, 232, 758571, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Illidari Ravager (GUID 75857) - On Action 1 Done - Start Path 758571'),
(-75857, 0, 1002, 0, 109, 0, 100, 0, 0, 758571, 0, 0, 0, 0, 49, 0, 0, 0, 0, 0, 0, 19, 22861, 50, 0, 0, 0, 0, 0, 0, 'Illidari Ravager (GUID 75857) - On Path 758571 Finished - Start Attacking'),
(-75859, 0, 1000, 0, 11, 0, 100, 0, 0, 0, 0, 0, 0, 0, 232, 758590, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Illidari Ravager (GUID 75859) - On Respawn - Start Path 758590'),
(-75859, 0, 1001, 0, 72, 0, 100, 0, 1, 0, 0, 0, 0, 0, 232, 758591, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Illidari Ravager (GUID 75859) - On Action 1 Done - Start Path 758591'),
(-75859, 0, 1002, 0, 109, 0, 100, 0, 0, 758591, 0, 0, 0, 0, 49, 0, 0, 0, 0, 0, 0, 19, 22861, 50, 0, 0, 0, 0, 0, 0, 'Illidari Ravager (GUID 75859) - On Path 758591 Finished - Start Attacking'),
(-75861, 0, 1000, 0, 11, 0, 100, 0, 0, 0, 0, 0, 0, 0, 232, 758610, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Illidari Ravager (GUID 75861) - On Respawn - Start Path 758610'),
(-75861, 0, 1001, 0, 72, 0, 100, 0, 1, 0, 0, 0, 0, 0, 232, 758611, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Illidari Ravager (GUID 75861) - On Action 1 Done - Start Path 758611'),
(-75861, 0, 1002, 0, 109, 0, 100, 0, 0, 758611, 0, 0, 0, 0, 49, 0, 0, 0, 0, 0, 0, 19, 22861, 50, 0, 0, 0, 0, 0, 0, 'Illidari Ravager (GUID 75861) - On Path 758611 Finished - Start Attacking'),
(-75863, 0, 1000, 0, 11, 0, 100, 0, 0, 0, 0, 0, 0, 0, 232, 758630, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Illidari Ravager (GUID 75863) - On Respawn - Start Path 758630'),
(-75863, 0, 1001, 0, 72, 0, 100, 0, 1, 0, 0, 0, 0, 0, 232, 758631, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Illidari Ravager (GUID 75863) - On Action 1 Done - Start Path 758631'),
(-75863, 0, 1002, 0, 109, 0, 100, 0, 0, 758631, 0, 0, 0, 0, 49, 0, 0, 0, 0, 0, 0, 19, 22861, 50, 0, 0, 0, 0, 0, 0, 'Illidari Ravager (GUID 75863) - On Path 758631 Finished - Start Attacking'),
(-75865, 0, 1000, 0, 11, 0, 100, 0, 0, 0, 0, 0, 0, 0, 232, 758650, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Shadowhoof Assassin (GUID 75865) - On Respawn - Start Path 758650'),
(-75865, 0, 1001, 0, 72, 0, 100, 0, 1, 0, 0, 0, 0, 0, 232, 758651, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Shadowhoof Assassin (GUID 75865) - On Action 1 Done - Start Path 758651'),
(-75865, 0, 1002, 0, 109, 0, 100, 0, 0, 758651, 0, 0, 0, 0, 49, 0, 0, 0, 0, 0, 0, 19, 22861, 50, 0, 0, 0, 0, 0, 0, 'Shadowhoof Assassin (GUID 75865) - On Path 758651 Finished - Start Attacking'),
(-75868, 0, 1000, 0, 11, 0, 100, 0, 0, 0, 0, 0, 0, 0, 232, 758680, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Shadowhoof Assassin (GUID 75868) - On Respawn - Start Path 758680'),
(-75868, 0, 1001, 0, 72, 0, 100, 0, 1, 0, 0, 0, 0, 0, 232, 758681, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Shadowhoof Assassin (GUID 75868) - On Action 1 Done - Start Path 758681'),
(-75868, 0, 1002, 0, 109, 0, 100, 0, 0, 758681, 0, 0, 0, 0, 49, 0, 0, 0, 0, 0, 0, 19, 22861, 50, 0, 0, 0, 0, 0, 0, 'Shadowhoof Assassin (GUID 75868) - On Path 758681 Finished - Start Attacking'),
(-75871, 0, 1000, 0, 11, 0, 100, 0, 0, 0, 0, 0, 0, 0, 232, 758710, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Shadowhoof Assassin (GUID 75871) - On Respawn - Start Path 758710'),
(-75871, 0, 1001, 0, 72, 0, 100, 0, 1, 0, 0, 0, 0, 0, 232, 758711, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Shadowhoof Assassin (GUID 75871) - On Action 1 Done - Start Path 758711'),
(-75871, 0, 1002, 0, 109, 0, 100, 0, 0, 758711, 0, 0, 0, 0, 49, 0, 0, 0, 0, 0, 0, 19, 22861, 50, 0, 0, 0, 0, 0, 0, 'Shadowhoof Assassin (GUID 75871) - On Path 758711 Finished - Start Attacking');

-- Defenders roam the front line instead of idling up to 60 yd behind it, where most of them never joined the battle
UPDATE `creature` SET `position_x` = -3549.3281, `position_y` = 510.5261, `position_z` = 19.892445, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 17336 AND `id` = 22861;
UPDATE `creature` SET `position_x` = -3559.332, `position_y` = 515.09375, `position_z` = 18.859188, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 17566 AND `id` = 22861;
UPDATE `creature` SET `position_x` = -3579.9636, `position_y` = 511.41174, `position_z` = 20.629023, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 17577 AND `id` = 22861;
UPDATE `creature` SET `position_x` = -3566.666, `position_y` = 517.70703, `position_z` = 18.6215, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 17579 AND `id` = 22861;
UPDATE `creature` SET `position_x` = -3576.4026, `position_y` = 513.9241, `position_z` = 19.619638, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 18044 AND `id` = 22861;
UPDATE `creature` SET `position_x` = -3569.6226, `position_y` = 505.9006, `position_z` = 20.83844, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 18051 AND `id` = 22861;
UPDATE `creature` SET `position_x` = -3570.22, `position_y` = 512.6831, `position_z` = 19.680653, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 18053 AND `id` = 22861;
UPDATE `creature` SET `position_x` = -3565.4421, `position_y` = 515.2158, `position_z` = 19.006945, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 18054 AND `id` = 22861;
UPDATE `creature` SET `position_x` = -3545.152, `position_y` = 525.0304, `position_z` = 18.463673, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 18490 AND `id` = 22863;
UPDATE `creature` SET `position_x` = -3567.749, `position_y` = 527.708, `position_z` = 17.57063, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 18492 AND `id` = 22863;
UPDATE `creature` SET `position_x` = -3560.0405, `position_y` = 552.878, `position_z` = 14.369003, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 22307 AND `id` = 22863;
UPDATE `creature` SET `position_x` = -3563.9192, `position_y` = 534.7811, `position_z` = 16.910906, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 23710 AND `id` = 22863;
UPDATE `creature` SET `position_x` = -3564.0352, `position_y` = 526.77124, `position_z` = 17.668316, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 29049 AND `id` = 22863;
UPDATE `creature` SET `position_x` = -3562.4746, `position_y` = 529.17786, `position_z` = 17.349676, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 29050 AND `id` = 22863;
UPDATE `creature` SET `position_x` = -3556.0723, `position_y` = 527.68536, `position_z` = 17.601748, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 29051 AND `id` = 22863;
UPDATE `creature` SET `position_x` = -3553.9236, `position_y` = 534.3419, `position_z` = 17.042524, `wander_distance` = 10, `MovementType` = 1 WHERE `guid` = 29052 AND `id` = 22863;
UPDATE `creature_template` SET `detection_range` = 35 WHERE `entry` = 22863;

-- The summoners do not channel while they lie dead because Doomwalker is alive
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 22 AND `SourceGroup` = 3 AND `SourceEntry` = 22859 AND `SourceId` = 0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(22, 3, 22859, 0, 0, 1, 1, 29266, 0, 0, 1, 0, 0, '', 'Shadowhoof Summoner - Cast \'Arcane Channeling\' only without aura \'Permanent Feign Death\'');

-- Aldor and Scryer riders, the sensor sends one troop every 30 minutes
DELETE FROM `creature` WHERE `guid` BETWEEN 75875 AND 75884 AND `id` IN (22966, 22967);
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnMask`, `phaseMask`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `wander_distance`, `MovementType`, `VerifiedBuild`, `CreateObject`, `Comment`) VALUES
(75875, 22966, 530, 0, 0, 1, 1, 1, -3603.2, 738.1, -10.1, 4.9098, 3600, 0, 2, 0, 0, 'Black Temple battle: Aldor riders'),
(75876, 22966, 530, 0, 0, 1, 1, 1, -3606.16, 742.2, -9.4, 4.9098, 3600, 0, 2, 0, 0, 'Black Temple battle: Aldor riders'),
(75877, 22966, 530, 0, 0, 1, 1, 1, -3602.04, 743.02, -10.1, 4.9098, 3600, 0, 2, 0, 0, 'Black Temple battle: Aldor riders'),
(75878, 22966, 530, 0, 0, 1, 1, 1, -3609.12, 746.3, -8.9, 4.9098, 3600, 0, 2, 0, 0, 'Black Temple battle: Aldor riders'),
(75879, 22966, 530, 0, 0, 1, 1, 1, -3600.89, 747.95, -10.1, 4.9098, 3600, 0, 2, 0, 0, 'Black Temple battle: Aldor riders'),
(75880, 22967, 530, 0, 0, 1, 1, 1, -3603.2, 738.1, -10.1, 4.9098, 3600, 0, 2, 0, 0, 'Black Temple battle: Scryer riders'),
(75881, 22967, 530, 0, 0, 1, 1, 1, -3606.16, 742.2, -9.4, 4.9098, 3600, 0, 2, 0, 0, 'Black Temple battle: Scryer riders'),
(75882, 22967, 530, 0, 0, 1, 1, 1, -3602.04, 743.02, -10.1, 4.9098, 3600, 0, 2, 0, 0, 'Black Temple battle: Scryer riders'),
(75883, 22967, 530, 0, 0, 1, 1, 1, -3609.12, 746.3, -8.9, 4.9098, 3600, 0, 2, 0, 0, 'Black Temple battle: Scryer riders'),
(75884, 22967, 530, 0, 0, 1, 1, 1, -3600.89, 747.95, -10.1, 4.9098, 3600, 0, 2, 0, 0, 'Black Temple battle: Scryer riders');

DELETE FROM `creature_addon` WHERE `guid` BETWEEN 75875 AND 75884;
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `visibilityDistanceType`, `auras`) VALUES
(75875, 758750, 19872, 0, 0, 0, 0, NULL),
(75876, 758760, 19872, 0, 0, 0, 0, NULL),
(75877, 758770, 19872, 0, 0, 0, 0, NULL),
(75878, 758780, 19872, 0, 0, 0, 0, NULL),
(75879, 758790, 19872, 0, 0, 0, 0, NULL),
(75880, 758750, 20359, 0, 0, 0, 0, NULL),
(75881, 758760, 20359, 0, 0, 0, 0, NULL),
(75882, 758770, 20359, 0, 0, 0, 0, NULL),
(75883, 758780, 20359, 0, 0, 0, 0, NULL),
(75884, 758790, 20359, 0, 0, 0, 0, NULL);

DELETE FROM `spawn_group_template` WHERE `groupId` IN (108, 109);
INSERT INTO `spawn_group_template` (`groupId`, `groupName`, `groupFlags`) VALUES
(108, 'Black Temple - Ramp Battle Aldor Riders', 4),
(109, 'Black Temple - Ramp Battle Scryer Riders', 4);
DELETE FROM `spawn_group` WHERE `groupId` IN (108, 109);
INSERT INTO `spawn_group` (`groupId`, `spawnType`, `spawnId`) VALUES
(108, 0, 75875),
(108, 0, 75876),
(108, 0, 75877),
(108, 0, 75878),
(108, 0, 75879),
(109, 0, 75880),
(109, 0, 75881),
(109, 0, 75882),
(109, 0, 75883),
(109, 0, 75884);

DELETE FROM `creature_formations` WHERE `memberGUID` BETWEEN 75875 AND 75884;
INSERT INTO `creature_formations` (`leaderGUID`, `memberGUID`, `dist`, `angle`, `groupAI`, `point_1`, `point_2`) VALUES
(75875, 75875, 0, 0, 3, 0, 0),
(75875, 75876, 0, 0, 3, 0, 0),
(75875, 75877, 0, 0, 3, 0, 0),
(75875, 75878, 0, 0, 3, 0, 0),
(75875, 75879, 0, 0, 3, 0, 0),
(75880, 75880, 0, 0, 3, 0, 0),
(75880, 75881, 0, 0, 3, 0, 0),
(75880, 75882, 0, 0, 3, 0, 0),
(75880, 75883, 0, 0, 3, 0, 0),
(75880, 75884, 0, 0, 3, 0, 0);

-- One lane per rider, shared by both troops
DELETE FROM `waypoint_data` WHERE `id` IN (758750, 758760, 758770, 758780, 758790);
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `delay`, `smoothTransition`, `move_type`) VALUES
(758750, 1, -3603.2, 738.1, -10.1, NULL, 90000, 1, 1),
(758750, 2, -3601.0, 727.1, -9.4, NULL, 0, 1, 1),
(758750, 3, -3594.8, 717.2, -8.1, NULL, 0, 1, 1),
(758750, 4, -3588.5, 706.2, -7.0, NULL, 0, 1, 1),
(758750, 5, -3588.1, 692.1, -4.5, NULL, 0, 1, 1),
(758750, 6, -3584.4, 672.5, -0.9, NULL, 0, 1, 1),
(758750, 7, -3581.6, 647.7, 4.5, NULL, 0, 1, 1),
(758750, 8, -3563.6, 623.5, 6.2, NULL, 0, 1, 1),
(758750, 9, -3563.25, 591.01, 10.08, NULL, 0, 1, 1),
(758750, 10, -3562.94, 571.73, 12.05, NULL, 0, 1, 1),
(758750, 11, -3558.86, 545.61, 15.54, NULL, 0, 1, 1),
(758750, 12, -3556.54, 512.3, 19.27, NULL, 0, 1, 1),
(758750, 13, -3560.62, 477.51, 22.77, NULL, 0, 1, 1),
(758750, 14, -3565.2, 441.17, 26.55, NULL, 0, 1, 1),
(758750, 15, -3570.85, 422.34, 28.49, NULL, 0, 1, 1),
(758750, 16, -3559.72, 397.32, 30.42, NULL, 0, 1, 1),
(758750, 17, -3558.82, 374.32, 32.7, NULL, 1, 1, 1),
(758760, 1, -3606.16, 742.2, -9.4, NULL, 90000, 1, 1),
(758760, 2, -3601.78, 726.79, -9.37, NULL, 0, 1, 1),
(758760, 3, -3595.52, 716.77, -8.1, NULL, 0, 1, 1),
(758760, 4, -3589.31, 705.98, -6.98, NULL, 0, 1, 1),
(758760, 5, -3588.93, 692.0, -4.45, NULL, 0, 1, 1),
(758760, 6, -3585.23, 672.38, -0.92, NULL, 0, 1, 1),
(758760, 7, -3583.53, 646.88, 4.7, NULL, 0, 1, 1),
(758760, 8, -3567.6, 622.21, 6.2, NULL, 0, 1, 1),
(758760, 9, -3567.45, 590.96, 10.06, NULL, 0, 1, 1),
(758760, 10, -3567.12, 571.33, 12.19, NULL, 0, 1, 1),
(758760, 11, -3563.04, 545.16, 15.52, NULL, 0, 1, 1),
(758760, 12, -3560.74, 512.41, 19.37, NULL, 0, 1, 1),
(758760, 13, -3564.79, 478.02, 23.07, NULL, 0, 1, 1),
(758760, 14, -3569.33, 441.94, 26.96, NULL, 0, 1, 1),
(758760, 15, -3572.93, 422.08, 28.91, NULL, 0, 1, 1),
(758760, 16, -3561.76, 396.81, 30.48, NULL, 0, 1, 1),
(758760, 17, -3560.92, 374.24, 32.65, NULL, 1, 1, 1),
(758770, 1, -3602.04, 743.02, -10.1, NULL, 90000, 1, 1),
(758770, 2, -3600.22, 727.41, -9.37, NULL, 0, 1, 1),
(758770, 3, -3594.08, 717.63, -8.2, NULL, 0, 1, 1),
(758770, 4, -3587.69, 706.42, -6.98, NULL, 0, 1, 1),
(758770, 5, -3587.27, 692.2, -4.45, NULL, 0, 1, 1),
(758770, 6, -3583.57, 672.62, -0.92, NULL, 0, 1, 1),
(758770, 7, -3579.67, 648.52, 4.52, NULL, 0, 1, 1),
(758770, 8, -3559.6, 624.79, 6.2, NULL, 0, 1, 1),
(758770, 9, -3559.05, 591.06, 10.23, NULL, 0, 1, 1),
(758770, 10, -3558.76, 572.13, 12.27, NULL, 0, 1, 1),
(758770, 11, -3554.68, 546.06, 15.58, NULL, 0, 1, 1),
(758770, 12, -3552.34, 512.19, 19.69, NULL, 0, 1, 1),
(758770, 13, -3556.45, 477.0, 23.31, NULL, 0, 1, 1),
(758770, 14, -3561.07, 440.4, 26.52, NULL, 0, 1, 1),
(758770, 15, -3568.77, 422.6, 28.82, NULL, 0, 1, 1),
(758770, 16, -3557.68, 397.83, 30.84, NULL, 0, 1, 1),
(758770, 17, -3556.72, 374.4, 32.8, NULL, 1, 1, 1),
(758780, 1, -3609.12, 746.3, -8.9, NULL, 90000, 1, 1),
(758780, 2, -3602.56, 726.47, -9.37, NULL, 0, 1, 1),
(758780, 3, -3596.24, 716.34, -8.1, NULL, 0, 1, 1),
(758780, 4, -3590.12, 705.77, -6.98, NULL, 0, 1, 1),
(758780, 5, -3589.77, 691.9, -4.45, NULL, 0, 1, 1),
(758780, 6, -3586.06, 672.26, -0.92, NULL, 0, 1, 1),
(758780, 7, -3585.47, 646.06, 4.5, NULL, 0, 1, 1),
(758780, 8, -3571.59, 620.91, 6.2, NULL, 0, 1, 1),
(758780, 9, -3571.65, 590.9, 10.2, NULL, 0, 1, 1),
(758780, 10, -3571.3, 570.92, 12.14, NULL, 0, 1, 1),
(758780, 11, -3567.21, 544.71, 15.31, NULL, 0, 1, 1),
(758780, 12, -3564.94, 512.52, 19.24, NULL, 0, 1, 1),
(758780, 13, -3568.96, 478.53, 22.88, NULL, 0, 1, 1),
(758780, 14, -3573.46, 442.7, 27.3, NULL, 0, 1, 1),
(758780, 15, -3575.02, 421.82, 28.8, NULL, 0, 1, 1),
(758780, 16, -3563.79, 396.3, 30.68, NULL, 0, 1, 1),
(758780, 17, -3563.02, 374.16, 32.63, NULL, 1, 1, 1),
(758790, 1, -3600.89, 747.95, -10.1, NULL, 90000, 1, 1),
(758790, 2, -3599.44, 727.73, -9.37, NULL, 0, 1, 1),
(758790, 3, -3593.36, 718.06, -8.2, NULL, 0, 1, 1),
(758790, 4, -3586.88, 706.63, -6.98, NULL, 0, 1, 1),
(758790, 5, -3586.43, 692.3, -4.45, NULL, 0, 1, 1),
(758790, 6, -3582.74, 672.74, -0.92, NULL, 0, 1, 1),
(758790, 7, -3577.73, 649.34, 4.5, NULL, 0, 1, 1),
(758790, 8, -3555.61, 626.09, 6.2, NULL, 0, 1, 1),
(758790, 9, -3554.85, 591.12, 10.44, NULL, 0, 1, 1),
(758790, 10, -3554.58, 572.54, 12.85, NULL, 0, 1, 1),
(758790, 11, -3550.51, 546.51, 16.26, NULL, 0, 1, 1),
(758790, 12, -3548.14, 512.08, 20.19, NULL, 0, 1, 1),
(758790, 13, -3552.28, 476.49, 23.49, NULL, 0, 1, 1),
(758790, 14, -3556.94, 439.64, 26.61, NULL, 0, 1, 1),
(758790, 15, -3566.68, 422.86, 28.32, NULL, 0, 1, 1),
(758790, 16, -3555.65, 398.34, 30.66, NULL, 0, 1, 1),
(758790, 17, -3554.62, 374.48, 32.86, NULL, 1, 1, 1);

UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (22966, 22967);
UPDATE `creature_template` SET `DamageModifier` = 1 WHERE `entry` = 22967;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (22966, 22967);
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param6`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_param4`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(22966, 0, 0, 0, 6, 0, 100, 0, 0, 0, 0, 0, 0, 0, 11, 39782, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Lightsworn Elekk Rider - On Just Died - Cast \'Summon Lightsworn Elekk\''),
(22966, 0, 1, 0, 108, 0, 100, 0, 17, 0, 0, 0, 0, 0, 41, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Lightsworn Elekk Rider - On Point 17 of Path Reached - Despawn Instant'),
(22967, 0, 0, 0, 0, 0, 100, 0, 2000, 6500, 13000, 16500, 0, 0, 11, 35871, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 'Scryer Cavalier - In Combat - Cast \'Spellbreaker\''),
(22967, 0, 1, 0, 0, 0, 100, 0, 10000, 20000, 120000, 120000, 0, 0, 11, 30931, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Scryer Cavalier - In Combat - Cast \'Battle Shout\''),
(22967, 0, 2, 0, 6, 0, 100, 0, 0, 0, 0, 0, 0, 0, 11, 39783, 2, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Scryer Cavalier - On Just Died - Cast \'Summon Scryer Hawkstrider\''),
(22967, 0, 3, 0, 108, 0, 100, 0, 17, 0, 0, 0, 0, 0, 41, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 'Scryer Cavalier - On Point 17 of Path Reached - Despawn Instant');
