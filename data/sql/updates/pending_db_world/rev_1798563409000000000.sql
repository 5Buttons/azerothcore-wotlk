-- Eastern Kingdoms: add verified patrols across Alterac Mountains, Burning Steppes,
-- Silverpine Forest, Westfall, Tirisfal Glades and Eastern Plaguelands
-- Ported from TrinityCore commit 1e0088144826ae2b116f9680237c0a22f9a968cc (Killyana)
-- Refs https://github.com/azerothcore/azerothcore-wotlk/issues/20234
-- Refs https://github.com/azerothcore/azerothcore-wotlk/issues/20702

-- Alterac Mountains: Lo'Grosh (2453, guid 69113)
UPDATE `creature` SET `wander_distance` = 0, `MovementType` = 2 WHERE `guid` = 69113 AND `id` = 2453;
DELETE FROM `creature_addon` WHERE `guid` = 69113;
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `visibilityDistanceType`, `auras`) VALUES
(69113, 691130, 0, 0, 0, 0, 0, NULL);
DELETE FROM `waypoint_data` WHERE `id` = 691130;
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `velocity`, `delay`, `smoothTransition`, `move_type`, `action`, `action_chance`, `wpguid`) VALUES
(691130, 1, 616.695, -675.454, 151.824, NULL, 0, 0, 0, 0, 0, 100, 0),
(691130, 2, 612.288, -683.58, 153.169, NULL, 0, 0, 0, 0, 0, 100, 0),
(691130, 3, 610.387, -695.678, 152.379, NULL, 0, 0, 0, 0, 0, 100, 0),
(691130, 4, 606.786, -704.271, 151.857, NULL, 0, 0, 0, 0, 0, 100, 0),
(691130, 5, 600.036, -710.78, 151.199, NULL, 0, 0, 0, 0, 0, 100, 0),
(691130, 6, 587.783, -716.205, 149.476, NULL, 0, 0, 0, 0, 0, 100, 0),
(691130, 7, 576.543, -725.898, 150.469, NULL, 0, 0, 0, 0, 0, 100, 0),
(691130, 8, 586.344, -717.404, 149.329, NULL, 0, 0, 0, 0, 0, 100, 0),
(691130, 9, 595.769, -712.303, 149.753, NULL, 0, 0, 0, 0, 0, 100, 0),
(691130, 10, 600.992, -709.782, 151.391, NULL, 0, 0, 0, 0, 0, 100, 0),
(691130, 11, 608.745, -700.329, 151.574, NULL, 0, 0, 0, 0, 0, 100, 0),
(691130, 12, 614.029, -696.513, 152.62, NULL, 0, 0, 0, 0, 0, 100, 0),
(691130, 13, 625.471, -693.985, 153.691, NULL, 0, 0, 0, 0, 0, 100, 0),
(691130, 14, 633.585, -687.049, 155.356, NULL, 0, 0, 0, 0, 0, 100, 0),
(691130, 15, 631.456, -679.19, 154.09, NULL, 0, 0, 0, 0, 0, 100, 0),
(691130, 16, 624.023, -675.308, 152.823, NULL, 0, 0, 0, 0, 0, 100, 0);

-- Burning Steppes: Rogue Black Drake (Refs #20702) (14388, guid 53999)
UPDATE `creature` SET `wander_distance` = 0, `MovementType` = 2 WHERE `guid` = 53999 AND `id` = 14388;
DELETE FROM `creature_addon` WHERE `guid` = 53999;
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `visibilityDistanceType`, `auras`) VALUES
(53999, 539990, 0, 0, 0, 0, 0, NULL);
DELETE FROM `waypoint_data` WHERE `id` = 539990;
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `velocity`, `delay`, `smoothTransition`, `move_type`, `action`, `action_chance`, `wpguid`) VALUES
(539990, 1, -8155.34, -522.865, 200.452, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 2, -8166.09, -510.075, 202.345, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 3, -8169.66, -502.598, 200.66, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 4, -8178.07, -497.835, 200.168, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 5, -8186.22, -498.526, 199.483, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 6, -8195.25, -501.355, 199.026, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 7, -8200.07, -504.223, 198.899, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 8, -8203.39, -512.75, 199.67, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 9, -8199.36, -524.386, 200.329, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 10, -8188.88, -541.613, 199.787, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 11, -8179.26, -551.732, 199.892, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 12, -8177.94, -556.197, 199.94, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 13, -8183.08, -570.315, 200.28, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 14, -8182.24, -582.373, 200.45, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 15, -8179.32, -601.887, 200.002, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 16, -8175.93, -619.675, 200.348, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 17, -8168.96, -624.982, 199.969, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 18, -8161.55, -625.941, 199.943, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 19, -8152.82, -622.463, 199.902, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 20, -8149.24, -613.011, 199.762, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 21, -8145.28, -602.236, 200.102, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 22, -8140.28, -592.598, 202.016, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 23, -8133.6, -582.307, 200.452, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 24, -8141.01, -567.152, 200.486, NULL, 0, 0, 0, 0, 0, 100, 0),
(539990, 25, -8149.03, -542.259, 200.613, NULL, 0, 0, 0, 0, 0, 100, 0);

-- Silverpine Forest: Pyrewood Elder (1895, guid 18405)
UPDATE `creature` SET `wander_distance` = 0, `MovementType` = 2 WHERE `guid` = 18405 AND `id` = 1895;
DELETE FROM `creature_addon` WHERE `guid` = 18405;
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `visibilityDistanceType`, `auras`) VALUES
(18405, 184050, 0, 0, 1, 0, 0, NULL);
DELETE FROM `waypoint_data` WHERE `id` = 184050;
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `velocity`, `delay`, `smoothTransition`, `move_type`, `action`, `action_chance`, `wpguid`) VALUES
(184050, 1, -411.535, 1526.66, 19.7699, NULL, 0, 8000, 0, 0, 0, 100, 0),
(184050, 2, -410.567, 1511.67, 19.7685, NULL, 0, 0, 0, 0, 0, 100, 0),
(184050, 3, -405.985, 1510.65, 19.7708, NULL, 0, 0, 0, 0, 0, 100, 0),
(184050, 4, -398.266, 1509.93, 18.8687, NULL, 0, 0, 0, 0, 0, 100, 0),
(184050, 5, -397.207, 1505.54, 19.7708, NULL, 0, 8000, 0, 0, 0, 100, 0),
(184050, 6, -397.346, 1510.77, 18.8688, NULL, 0, 0, 0, 0, 0, 100, 0),
(184050, 7, -410.945, 1510.72, 19.7693, NULL, 0, 0, 0, 0, 0, 100, 0),
(184050, 8, -411.469, 1517.48, 19.7693, NULL, 0, 0, 0, 0, 0, 100, 0);

-- Westfall: Defias Smuggler (95, guid 90041)
UPDATE `creature` SET `wander_distance` = 0, `MovementType` = 2 WHERE `guid` = 90041 AND `id` = 95;
DELETE FROM `creature_addon` WHERE `guid` = 90041;
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `visibilityDistanceType`, `auras`) VALUES
(90041, 900410, 0, 0, 1, 0, 0, NULL);
DELETE FROM `waypoint_data` WHERE `id` = 900410;
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `velocity`, `delay`, `smoothTransition`, `move_type`, `action`, `action_chance`, `wpguid`) VALUES
(900410, 1, -9969.15, 1456.27, 44.7192, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 2, -9960.58, 1455.36, 43.4448, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 3, -9952.05, 1455.5, 40.5651, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 4, -9946.48, 1454, 40.2214, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 5, -9940.26, 1445.94, 39.7453, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 6, -9933.95, 1441.79, 39.1451, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 7, -9925.79, 1443.2, 39.3497, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 8, -9917.92, 1447.73, 40.1625, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 9, -9914.97, 1445.71, 40.3987, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 10, -9913.76, 1443.35, 39.4257, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 11, -9909.99, 1434.68, 38.8702, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 12, -9908.97, 1428.12, 38.7028, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 13, -9904.21, 1425.48, 38.4389, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 14, -9898.52, 1423.88, 39.8011, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 15, -9893.56, 1428.55, 39.6278, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 16, -9891.86, 1431.21, 39.5387, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 17, -9888.92, 1431.35, 39.531, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 18, -9887.57, 1425.97, 40.018, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 19, -9889.48, 1424.44, 40.0351, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 20, -9896.04, 1425.34, 39.7684, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 21, -9898.3, 1425.25, 39.7826, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 22, -9906.57, 1425.61, 38.5561, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 23, -9909.87, 1430.81, 38.8221, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 24, -9909.93, 1436.02, 38.8794, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 25, -9914.54, 1442.87, 39.4908, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 26, -9917.18, 1443.96, 40.0952, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 27, -9920.63, 1446.61, 39.6492, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 28, -9928.27, 1442.08, 39.1514, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 29, -9938.45, 1443.74, 39.403, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 30, -9944.35, 1452.16, 39.8543, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 31, -9947.75, 1454.71, 40.4998, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 32, -9952.14, 1456.48, 40.655, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 33, -9959.98, 1455.51, 43.2197, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 34, -9966.15, 1455.27, 44.3473, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 35, -9976.12, 1457.2, 45.025, NULL, 0, 0, 0, 0, 0, 100, 0),
(900410, 36, -9986.48, 1458.4, 43.4844, NULL, 0, 10000, 0, 0, 0, 100, 0),
(900410, 37, -9976.48, 1457.01, 44.9941, NULL, 0, 0, 0, 0, 0, 100, 0);

-- Westfall: Defias Trapper (504, guid 89873)
UPDATE `creature` SET `wander_distance` = 0, `MovementType` = 2 WHERE `guid` = 89873 AND `id` = 504;
DELETE FROM `creature_addon` WHERE `guid` = 89873;
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `visibilityDistanceType`, `auras`) VALUES
(89873, 898730, 0, 0, 1, 0, 0, NULL);
DELETE FROM `waypoint_data` WHERE `id` = 898730;
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `velocity`, `delay`, `smoothTransition`, `move_type`, `action`, `action_chance`, `wpguid`) VALUES
(898730, 1, -9905.38, 1455.49, 40.5512, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 2, -9900.58, 1456.89, 40.802, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 3, -9893.28, 1455.41, 42.261, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 4, -9887.53, 1453.9, 42.9743, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 5, -9883.09, 1449.88, 43.8347, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 6, -9877.56, 1448.37, 43.0558, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 7, -9869.84, 1454.23, 42.1904, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 8, -9861.81, 1457.42, 41.3076, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 9, -9852.55, 1456.19, 40.9584, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 10, -9846.59, 1447.79, 39.6063, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 11, -9844.13, 1444.97, 38.7451, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 12, -9840.1, 1442.96, 38.608, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 13, -9835.03, 1437.65, 38.104, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 14, -9829.97, 1429.85, 36.8358, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 15, -9824.08, 1422.61, 36.7725, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 16, -9822.06, 1414.82, 36.5494, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 17, -9827.69, 1406.77, 37.0739, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 18, -9835.17, 1402.49, 38.1617, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 19, -9840.1, 1399.01, 37.2781, NULL, 0, 5000, 0, 0, 0, 100, 0),
(898730, 20, -9835.19, 1403.34, 38.0557, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 21, -9826.48, 1407.31, 36.9075, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 22, -9822.35, 1413.44, 36.4663, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 23, -9821.58, 1420.99, 36.7161, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 24, -9826.35, 1426.04, 36.7791, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 25, -9833.7, 1433.08, 37.4882, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 26, -9835.7, 1437.88, 38.0263, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 27, -9838.73, 1441.97, 38.5593, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 28, -9851.85, 1453.4, 40.8199, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 29, -9856.47, 1457.48, 41.2725, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 30, -9864.58, 1457.72, 41.5878, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 31, -9873.31, 1451.29, 42.5803, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 32, -9879.42, 1448.21, 43.3249, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 33, -9884.03, 1449.77, 43.828, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 34, -9887.94, 1450.46, 42.5289, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 35, -9895.12, 1456.07, 41.9495, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 36, -9902.28, 1456.94, 40.6938, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 37, -9906.55, 1455.14, 40.4817, NULL, 0, 0, 0, 0, 0, 100, 0),
(898730, 38, -9916.02, 1449.06, 40.4695, NULL, 0, 10000, 0, 0, 0, 100, 0),
(898730, 39, -9911.93, 1451.17, 40.5618, NULL, 0, 0, 0, 0, 0, 100, 0);

-- Tirisfal Glades: Mindless Zombie (1501, guid 44961)
UPDATE `creature` SET `wander_distance` = 0, `MovementType` = 2 WHERE `guid` = 44961 AND `id` = 1501;
UPDATE `creature_addon` SET `path_id` = 449610 WHERE `guid` = 44961;
DELETE FROM `waypoint_data` WHERE `id` = 449610;
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `velocity`, `delay`, `smoothTransition`, `move_type`, `action`, `action_chance`, `wpguid`) VALUES
(449610, 1, 1900.23, 1551.08, 88.9628, 5.97202, 0, 40000, 0, 0, 0, 100, 0),
(449610, 2, 1906.85, 1549.28, 88.9631, NULL, 0, 0, 0, 0, 0, 100, 0),
(449610, 3, 1918.24, 1550.21, 86.8964, NULL, 0, 0, 0, 0, 0, 100, 0),
(449610, 4, 1921.96, 1559.95, 86.1943, NULL, 0, 0, 0, 0, 0, 100, 0),
(449610, 5, 1934.78, 1577.86, 82.6267, 0.907945, 0, 40000, 0, 0, 0, 100, 0),
(449610, 6, 1915.65, 1587.77, 84.535, NULL, 0, 0, 0, 0, 0, 100, 0),
(449610, 7, 1889.43, 1586.55, 88.8601, 2.76541, 0, 4000, 0, 0, 0, 100, 0);

-- Tirisfal Glades: Wretched Ghoul (1502, guid 44958)
UPDATE `creature` SET `wander_distance` = 0, `MovementType` = 2 WHERE `guid` = 44958 AND `id` = 1502;
UPDATE `creature_addon` SET `path_id` = 449580 WHERE `guid` = 44958;
DELETE FROM `waypoint_data` WHERE `id` = 449580;
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `velocity`, `delay`, `smoothTransition`, `move_type`, `action`, `action_chance`, `wpguid`) VALUES
(449580, 1, 1908.16, 1561.51, 87.9566, NULL, 0, 0, 0, 0, 0, 100, 0),
(449580, 2, 1923.33, 1571.39, 85.1808, NULL, 0, 0, 0, 0, 0, 100, 0),
(449580, 3, 1926.58, 1584, 83.058, NULL, 0, 0, 0, 0, 0, 100, 0),
(449580, 4, 1910.97, 1588.5, 85.4029, NULL, 0, 0, 0, 0, 0, 100, 0),
(449580, 5, 1894.6, 1587.11, 88.0001, 2.89772, 0, 5000, 0, 0, 0, 100, 0);

-- Tirisfal Glades: Wretched Ghoul (1502, guid 44963)
UPDATE `creature` SET `wander_distance` = 0, `MovementType` = 2 WHERE `guid` = 44963 AND `id` = 1502;
UPDATE `creature_addon` SET `path_id` = 449630 WHERE `guid` = 44963;
DELETE FROM `waypoint_data` WHERE `id` = 449630;
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `velocity`, `delay`, `smoothTransition`, `move_type`, `action`, `action_chance`, `wpguid`) VALUES
(449630, 1, 2006.05, 1454.44, 64.1648, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 2, 2006.37, 1434.88, 60.6175, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 3, 2011.69, 1419.43, 59.1989, NULL, 0, 10000, 0, 0, 0, 100, 0),
(449630, 4, 2010.56, 1450.87, 63.3095, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 5, 2023.36, 1471.91, 70.0838, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 6, 2026.54, 1483.65, 74.5369, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 7, 2034.93, 1512.63, 77.4423, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 8, 2034.23, 1542.4, 78.9033, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 9, 2044.79, 1559.33, 77.3526, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 10, 2055.48, 1569.07, 76.6675, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 11, 2066.95, 1582.56, 72.7916, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 12, 2059.89, 1592.67, 69.8003, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 13, 2044.41, 1601.97, 70.767, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 14, 2019.69, 1604.92, 72.013, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 15, 2005.95, 1607.29, 75.285, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 16, 1994.46, 1609.71, 80.6842, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 17, 1990.74, 1608.39, 81.8524, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 18, 1988.38, 1602.39, 82.3258, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 19, 1994.32, 1596.89, 81.5804, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 20, 1988.21, 1580.99, 81.4986, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 21, 1985.21, 1580.47, 81.6659, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 22, 2000.68, 1557.37, 78.3015, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 23, 2005.03, 1528.91, 76.1858, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 24, 2008.91, 1517.57, 75.1868, NULL, 0, 0, 0, 0, 0, 100, 0),
(449630, 25, 2008.44, 1478, 69.2912, NULL, 0, 0, 0, 0, 0, 100, 0);

-- Eastern Plaguelands: Val'kyr Battle-maiden (31095, guid 130490)
UPDATE `creature` SET `wander_distance` = 0, `MovementType` = 2 WHERE `guid` = 130490 AND `id` = 31095;
DELETE FROM `creature_addon` WHERE `guid` = 130490;
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `visibilityDistanceType`, `auras`) VALUES
(130490, 1304900, 0, 50331648, 1, 0, 0, NULL);
DELETE FROM `waypoint_data` WHERE `id` = 1304900;
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `velocity`, `delay`, `smoothTransition`, `move_type`, `action`, `action_chance`, `wpguid`) VALUES
(1304900, 1, 2502.84, -5616.48, 432.943, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304900, 2, 2504.11, -5590.47, 432.905, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304900, 3, 2494.05, -5577.2, 433.731, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304900, 4, 2471.94, -5577.82, 433.117, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304900, 5, 2454.16, -5602.11, 434.512, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304900, 6, 2477.43, -5633.17, 434.415, NULL, 0, 0, 0, 0, 0, 100, 0);

-- Eastern Plaguelands: Val'kyr Battle-maiden (31095, guid 130491)
UPDATE `creature` SET `wander_distance` = 0, `MovementType` = 2 WHERE `guid` = 130491 AND `id` = 31095;
DELETE FROM `creature_addon` WHERE `guid` = 130491;
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `visibilityDistanceType`, `auras`) VALUES
(130491, 1304910, 0, 50331648, 1, 0, 0, NULL);
DELETE FROM `waypoint_data` WHERE `id` = 1304910;
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `velocity`, `delay`, `smoothTransition`, `move_type`, `action`, `action_chance`, `wpguid`) VALUES
(1304910, 1, 2472.95, -5595.96, 427.061, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304910, 2, 2497.12, -5583.22, 427.061, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304910, 3, 2494.59, -5562.15, 426.705, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304910, 4, 2471.2, -5554.49, 426.149, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304910, 5, 2451.5, -5563.65, 427.061, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304910, 6, 2447.21, -5581.95, 427.061, NULL, 0, 0, 0, 0, 0, 100, 0);

-- Eastern Plaguelands: Val'kyr Battle-maiden (31095, guid 130493)
UPDATE `creature` SET `wander_distance` = 0, `MovementType` = 2 WHERE `guid` = 130493 AND `id` = 31095;
DELETE FROM `creature_addon` WHERE `guid` = 130493;
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `visibilityDistanceType`, `auras`) VALUES
(130493, 1304930, 0, 50331648, 1, 0, 0, NULL);
DELETE FROM `waypoint_data` WHERE `id` = 1304930;
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `velocity`, `delay`, `smoothTransition`, `move_type`, `action`, `action_chance`, `wpguid`) VALUES
(1304930, 1, 2424.46, -5574.49, 430.977, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304930, 2, 2427.46, -5595.36, 430.977, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304930, 3, 2444.23, -5598.51, 430.977, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304930, 4, 2454.89, -5586.1, 430.977, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304930, 5, 2453.33, -5568.18, 430.977, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304930, 6, 2434.54, -5563.2, 430.977, NULL, 0, 0, 0, 0, 0, 100, 0);

-- Eastern Plaguelands: Val'kyr Battle-maiden (31095, guid 130494)
UPDATE `creature` SET `wander_distance` = 0, `MovementType` = 2 WHERE `guid` = 130494 AND `id` = 31095;
DELETE FROM `creature_addon` WHERE `guid` = 130494;
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `visibilityDistanceType`, `auras`) VALUES
(130494, 1304940, 0, 50331648, 1, 0, 0, NULL);
DELETE FROM `waypoint_data` WHERE `id` = 1304940;
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `velocity`, `delay`, `smoothTransition`, `move_type`, `action`, `action_chance`, `wpguid`) VALUES
(1304940, 1, 2465.76, -5620, 434.171, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304940, 2, 2454.56, -5606.66, 433.226, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304940, 3, 2431.77, -5618.29, 432.56, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304940, 4, 2444.1, -5629.27, 432.948, NULL, 0, 0, 0, 0, 0, 100, 0),
(1304940, 5, 2461.61, -5633.12, 432.837, NULL, 0, 0, 0, 0, 0, 100, 0);
