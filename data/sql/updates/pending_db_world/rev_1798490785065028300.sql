-- Pool the chests of Outland and of the blood elf and draenei zones, at most one chest per group
-- Groups, spawns and coordinates ported from cMaNGOS tbc-db

-- Bloodmyst Isle: replace the starting zone chests (2843) with the chests of the zone, the pool keeps its Giant Clams
DELETE FROM `gameobject` WHERE `id` = 2843 AND `guid` IN (2134842, 2134843, 2134844, 2134845, 2134846, 2134847, 2134850, 2134852, 2134855, 2134856, 2134857, 2134858, 2134859, 2134860, 2134861, 2134865, 2134866);
DELETE FROM `pool_gameobject` WHERE `pool_entry` = 11647 AND `guid` IN (2134842, 2134843, 2134844, 2134845, 2134846, 2134847, 2134850, 2134852, 2134855, 2134856, 2134857, 2134858, 2134859, 2134860, 2134861, 2134865, 2134866);
UPDATE `pool_template` SET `max_limit` = 4, `description` = 'Bloodmyst Isle - Giant Clam (2744)' WHERE `entry` = 11647;

-- Hellfire Peninsula
SET @OGUID := 6448;
SET @POOL := 16437;

-- Missing spawns
DELETE FROM `gameobject` WHERE `id` IN (181798, 181800) AND `guid` BETWEEN @OGUID + 0 AND @OGUID + 14;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(@OGUID + 0, 181798, 530, 1, 1, -179.87744140625, 2492.4365234375, 41.87557220458984375, 1.48352968692779541, 0, 0, 0.675590157508850097, 0.737277328968048095, 600, 100, 1), -- Hellfire Peninsula - Fel Iron Chest (181798) 1
(@OGUID + 1, 181798, 530, 1, 1, 41.69596481323242187, 3226.255126953125, 18.98811149597167968, 2.426007747650146484, 0, 0, 0.936672210693359375, 0.350207328796386718, 600, 100, 1), -- Hellfire Peninsula - Fel Iron Chest (181798) 2
(@OGUID + 2, 181798, 530, 1, 1, -140.845169067382812, 3116.1318359375, 5.56848001480102539, -1.72787463665008544, 0, 0, -0.76040554046630859, 0.649448513984680175, 600, 100, 1), -- Hellfire Peninsula - Fel Iron Chest (181798) 2
(@OGUID + 3, 181798, 530, 1, 1, -1123.149658203125, 3201.815185546875, 67.23313140869140625, 1.448621988296508789, 0, 0, 0.662619590759277343, 0.748956084251403808, 600, 100, 1), -- Hellfire Peninsula - Fel Iron Chest (181798) 3
(@OGUID + 4, 181798, 530, 1, 1, -1186.9873046875, 2598.97998046875, 35.83261489868164062, 6.073746204376220703, 0, 0, -0.10452842712402343, 0.994521915912628173, 600, 100, 1), -- Hellfire Peninsula - Fel Iron Chest (181798) 4
(@OGUID + 5, 181798, 530, 1, 1, -1276.03564453125, 2647.8046875, 11.09479522705078125, 1.518436193466186523, 0, 0, 0.6883544921875, 0.725374460220336914, 600, 100, 1), -- Hellfire Peninsula - Fel Iron Chest (181798) 4
(@OGUID + 6, 181798, 530, 1, 1, -971.61004638671875, 2003.9351806640625, 67.56810760498046875, -1.22173047065734863, 0, 0, 0.57357645034790039, -0.81915205717086791, 600, 100, 1), -- Hellfire Peninsula - Fel Iron Chest (181798) 5
(@OGUID + 7, 181798, 530, 1, 1, -972.6639404296875, 2142.263427734375, 23.21648979187011718, 0.663223206996917724, 0, 0, 0.325567245483398437, 0.945518851280212402, 600, 100, 1), -- Hellfire Peninsula - Fel Iron Chest (181798) 6
(@OGUID + 8, 181798, 530, 1, 1, -1146.0362548828125, 2061.357177734375, 68.76450347900390625, 2.094393253326416015, 0, 0, 0.866024971008300781, 0.50000077486038208, 600, 100, 1), -- Hellfire Peninsula - Fel Iron Chest (181798) 6
(@OGUID + 9, 181798, 530, 1, 1, -1202.16748046875, 1912.8424072265625, 81.37363433837890625, 6.265733242034912109, 0, 0, -0.00872611999511718, 0.999961912631988525, 600, 100, 1), -- Hellfire Peninsula - Fel Iron Chest (181798) 6
(@OGUID + 10, 181800, 530, 1, 1, -386.266937255859375, 2958.8134765625, -60.63543701171875, 1.134464025497436523, 0, 0, 0.537299633026123046, 0.84339141845703125, 600, 100, 1), -- Hellfire Peninsula - Heavy Fel Iron Chest (181800) 1
(@OGUID + 11, 181800, 530, 1, 1, -1349.0133056640625, 4045.209716796875, 117.1131591796875, 0.174532115459442138, 0, 0, 0.087155342102050781, 0.996194720268249511, 600, 100, 1), -- Hellfire Peninsula - Heavy Fel Iron Chest (181800) 2
(@OGUID + 12, 181800, 530, 1, 1, -702.93634033203125, 4794.07373046875, 49.25712966918945312, 0.331610709428787231, 0, 0, 0.16504669189453125, 0.986285746097564697, 600, 100, 1), -- Hellfire Peninsula - Heavy Fel Iron Chest (181800) 3
(@OGUID + 13, 181800, 530, 1, 1, -538.170166015625, 4736.44580078125, 38.38035964965820312, 1.85004889965057373, 0, 0, 0.798635482788085937, 0.60181504487991333, 600, 100, 1), -- Hellfire Peninsula - Heavy Fel Iron Chest (181800) 3
(@OGUID + 14, 181800, 530, 1, 1, -618.5860595703125, 4863.84375, 41.418060302734375, -0.7853967547416687, 0, 0, -0.38268280029296875, 0.923879802227020263, 600, 100, 1); -- Hellfire Peninsula - Heavy Fel Iron Chest (181800) 3

-- Existing spawns
UPDATE `gameobject` SET `spawntimesecs` = 600 WHERE `id` IN (181798, 181800) AND `guid` IN (30390, 30392, 32136, 85679, 85680, 85681, 85682, 85683, 85685, 85687, 85688, 85690, 85691, 85699, 85701, 85702, 85704, 85705, 85858, 87382);

DELETE FROM `pool_template` WHERE `entry` BETWEEN @POOL + 0 AND @POOL + 8;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(@POOL + 0, 1, 'Hellfire Peninsula - Fel Iron Chest (181798) 1'),
(@POOL + 1, 1, 'Hellfire Peninsula - Fel Iron Chest (181798) 2'),
(@POOL + 2, 1, 'Hellfire Peninsula - Fel Iron Chest (181798) 3'),
(@POOL + 3, 1, 'Hellfire Peninsula - Fel Iron Chest (181798) 4'),
(@POOL + 4, 1, 'Hellfire Peninsula - Fel Iron Chest (181798) 5'),
(@POOL + 5, 1, 'Hellfire Peninsula - Fel Iron Chest (181798) 6'),
(@POOL + 6, 1, 'Hellfire Peninsula - Heavy Fel Iron Chest (181800) 1'),
(@POOL + 7, 1, 'Hellfire Peninsula - Heavy Fel Iron Chest (181800) 2'),
(@POOL + 8, 1, 'Hellfire Peninsula - Heavy Fel Iron Chest (181800) 3');

DELETE FROM `pool_gameobject` WHERE `guid` IN (30390, 30392, 32136, 85679, 85680, 85681, 85682, 85683, 85685, 85687, 85688, 85690, 85691, 85699, 85701, 85702, 85704, 85705, 85858, 87382) OR `guid` BETWEEN @OGUID + 0 AND @OGUID + 14;
INSERT INTO `pool_gameobject` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(@OGUID + 0, @POOL + 0, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 1'),
(30390, @POOL + 0, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 1'),
(85682, @POOL + 0, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 1'),
(85681, @POOL + 0, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 1'),
(30392, @POOL + 1, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 2'),
(@OGUID + 1, @POOL + 1, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 2'),
(@OGUID + 2, @POOL + 1, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 2'),
(85685, @POOL + 1, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 2'),
(85687, @POOL + 2, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 3'),
(85688, @POOL + 2, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 3'),
(85683, @POOL + 2, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 3'),
(@OGUID + 3, @POOL + 2, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 3'),
(87382, @POOL + 3, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 4'),
(85679, @POOL + 3, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 4'),
(@OGUID + 4, @POOL + 3, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 4'),
(@OGUID + 5, @POOL + 3, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 4'),
(85690, @POOL + 4, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 5'),
(@OGUID + 6, @POOL + 4, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 5'),
(85680, @POOL + 4, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 5'),
(32136, @POOL + 4, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 5'),
(85691, @POOL + 5, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 6'),
(@OGUID + 7, @POOL + 5, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 6'),
(@OGUID + 8, @POOL + 5, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 6'),
(@OGUID + 9, @POOL + 5, 0, 'Hellfire Peninsula - Fel Iron Chest (181798) 6'),
(85858, @POOL + 6, 0, 'Hellfire Peninsula - Heavy Fel Iron Chest (181800) 1'),
(@OGUID + 10, @POOL + 6, 0, 'Hellfire Peninsula - Heavy Fel Iron Chest (181800) 1'),
(85705, @POOL + 6, 0, 'Hellfire Peninsula - Heavy Fel Iron Chest (181800) 1'),
(85704, @POOL + 6, 0, 'Hellfire Peninsula - Heavy Fel Iron Chest (181800) 1'),
(85699, @POOL + 7, 0, 'Hellfire Peninsula - Heavy Fel Iron Chest (181800) 2'),
(85702, @POOL + 7, 0, 'Hellfire Peninsula - Heavy Fel Iron Chest (181800) 2'),
(@OGUID + 11, @POOL + 7, 0, 'Hellfire Peninsula - Heavy Fel Iron Chest (181800) 2'),
(85701, @POOL + 8, 0, 'Hellfire Peninsula - Heavy Fel Iron Chest (181800) 3'),
(@OGUID + 12, @POOL + 8, 0, 'Hellfire Peninsula - Heavy Fel Iron Chest (181800) 3'),
(@OGUID + 13, @POOL + 8, 0, 'Hellfire Peninsula - Heavy Fel Iron Chest (181800) 3'),
(@OGUID + 14, @POOL + 8, 0, 'Hellfire Peninsula - Heavy Fel Iron Chest (181800) 3');

-- Zangarmarsh
SET @OGUID := 2503;
SET @POOL := 16446;

-- Missing spawns
DELETE FROM `gameobject` WHERE `id` IN (181798, 181800) AND `guid` BETWEEN @OGUID + 0 AND @OGUID + 20;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(@OGUID + 0, 181798, 530, 1, 1, 391.253570556640625, 8138.94970703125, 23.19344902038574218, -2.33874130249023437, 0, 0, 0.920504868030548095, -0.39073115587234497, 600, 100, 1), -- Zangarmarsh - Fel Iron Chest (181798) 1
(@OGUID + 1, 181798, 530, 1, 1, 1183.2652587890625, 8162.68994140625, 18.69678688049316406, -1.30899691581726074, 0, 0, 0.608761429786682128, -0.79335331916809082, 600, 100, 1), -- Zangarmarsh - Fel Iron Chest (181798) 2
(@OGUID + 2, 181798, 530, 1, 1, 1200.7896728515625, 8301.7578125, 18.50835227966308593, -1.85004889965057373, 0, 0, -0.79863548278808593, 0.60181504487991333, 600, 100, 1), -- Zangarmarsh - Fel Iron Chest (181798) 2
(@OGUID + 3, 181798, 530, 1, 1, 1081.7689208984375, 8194.19921875, 22.323333740234375, 1.448621988296508789, 0, 0, 0.662619590759277343, 0.748956084251403808, 600, 100, 1), -- Zangarmarsh - Fel Iron Chest (181798) 2
(@OGUID + 4, 181798, 530, 1, 1, 1045.2740478515625, 8260.9921875, 57.65306854248046875, 3.019413232803344726, 0, 0, 0.998134613037109375, 0.061051756143569946, 600, 100, 1), -- Zangarmarsh - Fel Iron Chest (181798) 2
(@OGUID + 5, 181798, 530, 1, 1, -901.94268798828125, 5313.833984375, 18.95525741577148437, 2.600535154342651367, 0, 0, 0.963629722595214843, 0.26724100112915039, 600, 100, 1), -- Zangarmarsh - Fel Iron Chest (181798) 3
(@OGUID + 6, 181798, 530, 1, 1, -830.38824462890625, 5182.94921875, 18.86099815368652343, -0.15707901120185852, 0, 0, -0.07845878601074218, 0.996917366981506347, 600, 100, 1), -- Zangarmarsh - Fel Iron Chest (181798) 3
(@OGUID + 7, 181798, 530, 1, 1, -439.294708251953125, 6293.986328125, 18.7300872802734375, 2.216568231582641601, 0, 0, 0.894934356212615966, 0.446197777986526489, 600, 100, 1), -- Zangarmarsh - Fel Iron Chest (181798) 4
(@OGUID + 8, 181798, 530, 1, 1, -383.82073974609375, 7235.703125, 55.8798065185546875, 0.855210542678833007, 0, 0, 0.414692878723144531, 0.909961462020874023, 600, 100, 1), -- Zangarmarsh - Fel Iron Chest (181798) 4
(@OGUID + 9, 181800, 530, 1, 1, -367.385406494140625, 6363.375, 22.31655693054199218, -1.67551600933074951, 0, 0, 0.743144810199737548, -0.66913068294525146, 600, 100, 1), -- Zangarmarsh - Heavy Fel Iron Chest (181800) 1
(@OGUID + 10, 181800, 530, 1, 1, -189.345382690429687, 7341.2421875, 57.22829055786132812, -2.75762009620666503, 0, 0, 0.981627166271209716, -0.19080902636051177, 600, 100, 1), -- Zangarmarsh - Heavy Fel Iron Chest (181800) 1
(@OGUID + 11, 181800, 530, 1, 1, -233.796875, 7015.77392578125, 24.36970710754394531, 0.331612557172775268, 0, 0, 0.165047600865364074, 0.986285626888275146, 600, 100, 1), -- Zangarmarsh - Heavy Fel Iron Chest (181800) 1
(@OGUID + 12, 181800, 530, 1, 1, -353.86566162109375, 6209.0400390625, 20.79122543334960937, 0.174532130360603332, 0, 0, 0.087155342102050781, 0.996194720268249511, 600, 100, 1), -- Zangarmarsh - Heavy Fel Iron Chest (181800) 1
(@OGUID + 13, 181800, 530, 1, 1, 551.1580810546875, 6208.140625, 22.06145668029785156, 2.687807083129882812, 0, 0, 0.974370062351226806, 0.224951043725013732, 600, 100, 1), -- Zangarmarsh - Heavy Fel Iron Chest (181800) 2
(@OGUID + 14, 181800, 530, 1, 1, 524.26983642578125, 8078.283203125, 22.77847671508789062, 1.169370651245117187, 0, 0, 0.551936984062194824, 0.833885848522186279, 600, 100, 1), -- Zangarmarsh - Heavy Fel Iron Chest (181800) 2
(@OGUID + 15, 181800, 530, 1, 1, 527.2637939453125, 8401.728515625, 22.14850616455078125, -2.6878066062927246, 0, 0, -0.97437000274658203, 0.224951311945915222, 600, 100, 1), -- Zangarmarsh - Heavy Fel Iron Chest (181800) 2
(@OGUID + 16, 181800, 530, 1, 1, 1012.1810302734375, 8556.3798828125, 22.26842880249023437, -0.40142565965652465, 0, 0, 0.199367895722389221, -0.979924738407135, 600, 100, 1), -- Zangarmarsh - Heavy Fel Iron Chest (181800) 3
(@OGUID + 17, 181800, 530, 1, 1, 1258.494140625, 8482.28125, 22.92793464660644531, 2.373644113540649414, 0, 0, 0.927183151245117187, 0.37460830807685852, 600, 100, 1), -- Zangarmarsh - Heavy Fel Iron Chest (181800) 3
(@OGUID + 18, 181800, 530, 1, 1, 1666.6529541015625, 8559.107421875, 2.789983987808227539, 5.672322273254394531, 0, 0, -0.3007049560546875, 0.953717231750488281, 600, 100, 1), -- Zangarmarsh - Heavy Fel Iron Chest (181800) 3
(@OGUID + 19, 181800, 530, 1, 1, -1114.5989990234375, 5197.68408203125, 57.19815444946289062, 0.488691240549087524, 0, 0, 0.241921424865722656, 0.970295846462249755, 600, 100, 1), -- Zangarmarsh - Heavy Fel Iron Chest (181800) 4
(@OGUID + 20, 181800, 530, 1, 1, -742.72210693359375, 5287.23388671875, 18.38446426391601562, -3.08918333053588867, 0, 0, -0.99965667724609375, 0.026201646775007247, 600, 100, 1); -- Zangarmarsh - Heavy Fel Iron Chest (181800) 4

-- Existing spawns
UPDATE `gameobject` SET `spawntimesecs` = 600 WHERE `id` IN (181798, 181800) AND `guid` IN (20368, 28315, 28317, 32769, 85684, 85686, 85850, 85856, 87383, 100161, 100162);

DELETE FROM `pool_template` WHERE `entry` BETWEEN @POOL + 0 AND @POOL + 7;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(@POOL + 0, 1, 'Zangarmarsh - Fel Iron Chest (181798) 1'),
(@POOL + 1, 1, 'Zangarmarsh - Fel Iron Chest (181798) 2'),
(@POOL + 2, 1, 'Zangarmarsh - Fel Iron Chest (181798) 3'),
(@POOL + 3, 1, 'Zangarmarsh - Fel Iron Chest (181798) 4'),
(@POOL + 4, 1, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 1'),
(@POOL + 5, 1, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 2'),
(@POOL + 6, 1, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 3'),
(@POOL + 7, 1, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 4');

DELETE FROM `pool_gameobject` WHERE `guid` IN (20368, 28315, 28317, 32769, 85684, 85686, 85850, 85856, 87383, 100161, 100162) OR `guid` BETWEEN @OGUID + 0 AND @OGUID + 20;
INSERT INTO `pool_gameobject` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(@OGUID + 0, @POOL + 0, 0, 'Zangarmarsh - Fel Iron Chest (181798) 1'),
(85684, @POOL + 0, 0, 'Zangarmarsh - Fel Iron Chest (181798) 1'),
(32769, @POOL + 0, 0, 'Zangarmarsh - Fel Iron Chest (181798) 1'),
(85850, @POOL + 0, 0, 'Zangarmarsh - Fel Iron Chest (181798) 1'),
(@OGUID + 1, @POOL + 1, 0, 'Zangarmarsh - Fel Iron Chest (181798) 2'),
(@OGUID + 2, @POOL + 1, 0, 'Zangarmarsh - Fel Iron Chest (181798) 2'),
(@OGUID + 3, @POOL + 1, 0, 'Zangarmarsh - Fel Iron Chest (181798) 2'),
(@OGUID + 4, @POOL + 1, 0, 'Zangarmarsh - Fel Iron Chest (181798) 2'),
(28315, @POOL + 2, 0, 'Zangarmarsh - Fel Iron Chest (181798) 3'),
(85686, @POOL + 2, 0, 'Zangarmarsh - Fel Iron Chest (181798) 3'),
(@OGUID + 5, @POOL + 2, 0, 'Zangarmarsh - Fel Iron Chest (181798) 3'),
(@OGUID + 6, @POOL + 2, 0, 'Zangarmarsh - Fel Iron Chest (181798) 3'),
(@OGUID + 7, @POOL + 3, 0, 'Zangarmarsh - Fel Iron Chest (181798) 4'),
(100162, @POOL + 3, 0, 'Zangarmarsh - Fel Iron Chest (181798) 4'),
(100161, @POOL + 3, 0, 'Zangarmarsh - Fel Iron Chest (181798) 4'),
(@OGUID + 8, @POOL + 3, 0, 'Zangarmarsh - Fel Iron Chest (181798) 4'),
(@OGUID + 9, @POOL + 4, 0, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 1'),
(@OGUID + 10, @POOL + 4, 0, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 1'),
(@OGUID + 11, @POOL + 4, 0, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 1'),
(@OGUID + 12, @POOL + 4, 0, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 1'),
(@OGUID + 13, @POOL + 5, 0, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 2'),
(@OGUID + 14, @POOL + 5, 0, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 2'),
(87383, @POOL + 5, 0, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 2'),
(@OGUID + 15, @POOL + 5, 0, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 2'),
(@OGUID + 16, @POOL + 6, 0, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 3'),
(85856, @POOL + 6, 0, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 3'),
(@OGUID + 17, @POOL + 6, 0, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 3'),
(@OGUID + 18, @POOL + 6, 0, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 3'),
(28317, @POOL + 7, 0, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 4'),
(20368, @POOL + 7, 0, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 4'),
(@OGUID + 19, @POOL + 7, 0, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 4'),
(@OGUID + 20, @POOL + 7, 0, 'Zangarmarsh - Heavy Fel Iron Chest (181800) 4');

-- Terokkar Forest
SET @OGUID := 48873;
SET @POOL := 16454;

-- Missing spawns
DELETE FROM `gameobject` WHERE `id` IN (181798, 181800, 181802) AND `guid` BETWEEN @OGUID + 0 AND @OGUID + 28;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(@OGUID + 0, 181798, 530, 1, 1, -1961.5946044921875, 3836.9892578125, 0.83604598045349121, 1.274090290069580078, 0, 0, 0.59482276439666748, 0.803856909275054931, 600, 100, 1), -- Terokkar Forest - Fel Iron Chest (181798) 1
(@OGUID + 1, 181798, 530, 1, 1, -1829.4605712890625, 3939.26904296875, 46.54673385620117187, -0.47123891115188598, 0, 0, 0.23344537615776062, -0.97236990928649902, 600, 100, 1), -- Terokkar Forest - Fel Iron Chest (181798) 1
(@OGUID + 2, 181798, 530, 1, 1, -1506.0181884765625, 4420.1689453125, 43.864044189453125, -2.23401761054992675, 0, 0, -0.89879322052001953, 0.438372820615768432, 600, 100, 1), -- Terokkar Forest - Fel Iron Chest (181798) 1
(@OGUID + 3, 181798, 530, 1, 1, -2084.54736328125, 4172.69873046875, 7.035593986511230468, -0.57595854997634887, 0, 0, 0.284015297889709472, -0.95881974697113037, 600, 100, 1), -- Terokkar Forest - Fel Iron Chest (181798) 2
(@OGUID + 4, 181800, 530, 1, 1, -2414.23876953125, 3194.213623046875, 2.195935964584350585, -1.51843619346618652, 0, 0, 0.6883544921875, -0.72537446022033691, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 1
(@OGUID + 5, 181800, 530, 1, 1, -2938.529052734375, 3414.76904296875, 1.8927459716796875, 0.157079622149467468, 0, 0, 0.078459098935127258, 0.996917307376861572, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 1
(@OGUID + 6, 181800, 530, 1, 1, -2249.10595703125, 3220.4609375, -4.05450201034545898, -2.42600750923156738, 0, 0, 0.936672151088714599, -0.35020741820335388, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 1
(@OGUID + 7, 181800, 530, 1, 1, -2505.796630859375, 4979.49609375, 35.2471923828125, 0.733038246631622314, 0, 0, 0.358367949724197387, 0.933580398559570312, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 2
(@OGUID + 8, 181800, 530, 1, 1, -2514.768310546875, 5483.62744140625, 8.370229721069335937, 2.321287870407104492, 0, 0, 0.917060077190399169, 0.398749083280563354, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 2
(@OGUID + 9, 181800, 530, 1, 1, -2916.90234375, 5600.67041015625, 1.160297036170959472, -2.16420817375183105, 0, 0, 0.882947564125061035, -0.46947157382965087, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 3
(@OGUID + 10, 181800, 530, 1, 1, -2914.831298828125, 5412.83837890625, -9.52778434753417968, 3.089232683181762695, 0, 0, 0.999657332897186279, 0.026176994666457176, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 3
(@OGUID + 11, 181800, 530, 1, 1, -3014.028564453125, 4963.83447265625, -21.854898452758789, 0.034906253218650817, 0, 0, 0.017452239990234375, 0.999847710132598876, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 3
(@OGUID + 12, 181800, 530, 1, 1, -3162.3857421875, 4974.78125, -9.27431964874267578, -0.64577174186706542, 0, 0, -0.31730461120605468, 0.948323667049407958, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 3
(@OGUID + 13, 181800, 530, 1, 1, -3499.341064453125, 4017.229248046875, 113.1058731079101562, -0.7679450511932373, 0, 0, 0.374606698751449584, -0.92718380689620971, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 4
(@OGUID + 14, 181800, 530, 1, 1, -3519.6767578125, 4080.487060546875, 93.65468597412109375, 1.727874636650085449, 0, 0, 0.760405540466308593, 0.649448513984680175, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 4
(@OGUID + 15, 181800, 530, 1, 1, -3419.600341796875, 4080.470458984375, 62.69320297241210937, -2.09439325332641601, 0, 0, -0.86602497100830078, 0.50000077486038208, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 4
(@OGUID + 16, 181800, 530, 1, 1, -3810.46923828125, 4721.01123046875, -24.4183540344238281, 3.141592741012573242, 0, 0, -1, 0, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 4
(@OGUID + 17, 181800, 530, 1, 1, -3669.57421875, 5720.74462890625, -1.09584999084472656, 0.680678486824035644, 0, 0, 0.333806872367858886, 0.942641496658325195, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 5
(@OGUID + 18, 181800, 530, 1, 1, -3234.878662109375, 6037.0673828125, 5.632462978363037109, -1.74532926082611083, 0, 0, 0.766044437885284423, -0.64278763532638549, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 5
(@OGUID + 19, 181800, 530, 1, 1, -3334.198486328125, 6060.14599609375, 0.305056989192962646, -2.6005406379699707, 0, 0, 0.963630497455596923, -0.26723831892013549, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 5
(@OGUID + 20, 181800, 530, 1, 1, -3574.23486328125, 5807.42578125, -3.28050899505615234, -2.7925267219543457, 0, 0, 0.984807729721069335, -0.17364819347858428, 600, 100, 1), -- Terokkar Forest - Heavy Fel Iron Chest (181800) 5
(@OGUID + 21, 181802, 530, 1, 1, -2416.78125, 4552.81005859375, 160.537322998046875, 1.989675283432006835, 0, 0, 0.838670551776885986, 0.544639050960540771, 600, 100, 1), -- Terokkar Forest - Adamantite Bound Chest (181802) 1
(@OGUID + 22, 181802, 530, 1, 1, -4110.73095703125, 3015.35498046875, 344.914306640625, -1.48352813720703125, 0, 0, -0.67558956146240234, 0.737277925014495849, 600, 100, 1), -- Terokkar Forest - Adamantite Bound Chest (181802) 1
(@OGUID + 23, 181802, 530, 1, 1, -3840.89673, 3324.47339, 324.0385, 4.50295162, 0, 0, -0.7771454, 0.6293211, 600, 100, 1), -- Terokkar Forest - Adamantite Bound Chest (181802) 1
(@OGUID + 24, 181802, 530, 1, 1, -2431.545654296875, 4753.94970703125, 153.1430511474609375, 3.054326057434082031, 0, 0, 0.999048233032226562, 0.043619453907012939, 600, 100, 1), -- Terokkar Forest - Adamantite Bound Chest (181802) 2
(@OGUID + 25, 181802, 530, 1, 1, -3874.913330078125, 3461.043701171875, 275.430908203125, 0.628316879272460937, 0, 0, 0.309016227722167968, 0.95105677843093872, 600, 100, 1), -- Terokkar Forest - Adamantite Bound Chest (181802) 2
(@OGUID + 26, 181802, 530, 1, 1, -3640.18310546875, 3751.6572265625, 302.94110107421875, 4.939284324645996093, 0, 0, -0.6225137710571289, 0.78260880708694458, 600, 100, 1), -- Terokkar Forest - Adamantite Bound Chest (181802) 2
(@OGUID + 27, 181802, 530, 1, 1, -3891.876708984375, 3666.93017578125, 335.90753173828125, 3.78736734390258789, 0, 0, -0.94832324981689453, 0.317305892705917358, 600, 100, 1), -- Terokkar Forest - Adamantite Bound Chest (181802) 2
(@OGUID + 28, 181802, 530, 1, 1, -3664.34033, 3388.45435, 312.956726, 1.64060688, 0, 0, 0.7313528, 0.6819993, 600, 100, 1); -- Terokkar Forest - Adamantite Bound Chest (181802) 2

-- Existing spawns
UPDATE `gameobject` SET `spawntimesecs` = 600 WHERE `id` IN (181798, 181800, 181802) AND `guid` IN (14107, 14690, 14829, 28414, 85677, 85678, 85689, 85700, 100314);

DELETE FROM `pool_template` WHERE `entry` BETWEEN @POOL + 0 AND @POOL + 8;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(@POOL + 0, 1, 'Terokkar Forest - Fel Iron Chest (181798) 1'),
(@POOL + 1, 1, 'Terokkar Forest - Fel Iron Chest (181798) 2'),
(@POOL + 2, 1, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 1'),
(@POOL + 3, 1, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 2'),
(@POOL + 4, 1, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 3'),
(@POOL + 5, 1, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 4'),
(@POOL + 6, 1, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 5'),
(@POOL + 7, 1, 'Terokkar Forest - Adamantite Bound Chest (181802) 1'),
(@POOL + 8, 1, 'Terokkar Forest - Adamantite Bound Chest (181802) 2');

DELETE FROM `pool_gameobject` WHERE `guid` IN (14107, 14690, 14829, 28414, 85677, 85678, 85689, 85700, 100314) OR `guid` BETWEEN @OGUID + 0 AND @OGUID + 28;
INSERT INTO `pool_gameobject` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(85689, @POOL + 0, 0, 'Terokkar Forest - Fel Iron Chest (181798) 1'),
(@OGUID + 0, @POOL + 0, 0, 'Terokkar Forest - Fel Iron Chest (181798) 1'),
(@OGUID + 1, @POOL + 0, 0, 'Terokkar Forest - Fel Iron Chest (181798) 1'),
(@OGUID + 2, @POOL + 0, 0, 'Terokkar Forest - Fel Iron Chest (181798) 1'),
(@OGUID + 3, @POOL + 1, 0, 'Terokkar Forest - Fel Iron Chest (181798) 2'),
(85678, @POOL + 1, 0, 'Terokkar Forest - Fel Iron Chest (181798) 2'),
(28414, @POOL + 1, 0, 'Terokkar Forest - Fel Iron Chest (181798) 2'),
(85677, @POOL + 1, 0, 'Terokkar Forest - Fel Iron Chest (181798) 2'),
(85700, @POOL + 2, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 1'),
(@OGUID + 4, @POOL + 2, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 1'),
(@OGUID + 5, @POOL + 2, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 1'),
(@OGUID + 6, @POOL + 2, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 1'),
(14107, @POOL + 3, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 2'),
(100314, @POOL + 3, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 2'),
(@OGUID + 7, @POOL + 3, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 2'),
(@OGUID + 8, @POOL + 3, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 2'),
(@OGUID + 9, @POOL + 4, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 3'),
(@OGUID + 10, @POOL + 4, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 3'),
(@OGUID + 11, @POOL + 4, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 3'),
(@OGUID + 12, @POOL + 4, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 3'),
(@OGUID + 13, @POOL + 5, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 4'),
(@OGUID + 14, @POOL + 5, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 4'),
(@OGUID + 15, @POOL + 5, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 4'),
(@OGUID + 16, @POOL + 5, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 4'),
(@OGUID + 17, @POOL + 6, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 5'),
(@OGUID + 18, @POOL + 6, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 5'),
(@OGUID + 19, @POOL + 6, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 5'),
(@OGUID + 20, @POOL + 6, 0, 'Terokkar Forest - Heavy Fel Iron Chest (181800) 5'),
(@OGUID + 21, @POOL + 7, 0, 'Terokkar Forest - Adamantite Bound Chest (181802) 1'),
(14690, @POOL + 7, 0, 'Terokkar Forest - Adamantite Bound Chest (181802) 1'),
(@OGUID + 22, @POOL + 7, 0, 'Terokkar Forest - Adamantite Bound Chest (181802) 1'),
(14829, @POOL + 7, 0, 'Terokkar Forest - Adamantite Bound Chest (181802) 1'),
(@OGUID + 23, @POOL + 7, 0, 'Terokkar Forest - Adamantite Bound Chest (181802) 1'),
(@OGUID + 24, @POOL + 8, 0, 'Terokkar Forest - Adamantite Bound Chest (181802) 2'),
(@OGUID + 25, @POOL + 8, 0, 'Terokkar Forest - Adamantite Bound Chest (181802) 2'),
(@OGUID + 26, @POOL + 8, 0, 'Terokkar Forest - Adamantite Bound Chest (181802) 2'),
(@OGUID + 27, @POOL + 8, 0, 'Terokkar Forest - Adamantite Bound Chest (181802) 2'),
(@OGUID + 28, @POOL + 8, 0, 'Terokkar Forest - Adamantite Bound Chest (181802) 2');

-- Nagrand
SET @OGUID := 7429;
SET @POOL := 16463;

-- Missing spawns
DELETE FROM `gameobject` WHERE `id` IN (181800, 181802, 181804) AND `guid` BETWEEN @OGUID + 0 AND @OGUID + 26;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(@OGUID + 0, 181800, 530, 1, 1, -1840.47705078125, 6373.99560546875, 46.06016921997070312, -1.29154384136199951, 0, 0, 0.601815104484558105, -0.79863548278808593, 600, 100, 1), -- Nagrand - Heavy Fel Iron Chest (181800) 1
(@OGUID + 1, 181800, 530, 1, 1, -1964.7078857421875, 6291.5771484375, 51.18033599853515625, 1.082104086875915527, 0, 0, 0.515038073062896728, 0.857167303562164306, 600, 100, 1), -- Nagrand - Heavy Fel Iron Chest (181800) 1
(@OGUID + 2, 181800, 530, 1, 1, -1797.5855712890625, 6279.11376953125, 84.53513336181640625, 2.007128477096557617, 0, 0, 0.84339141845703125, 0.537299633026123046, 600, 100, 1), -- Nagrand - Heavy Fel Iron Chest (181800) 1
(@OGUID + 3, 181800, 530, 1, 1, -2531.648681640625, 6313.48291015625, 14.16977882385253906, 3.071779489517211914, 0, 0, 0.999390840530395507, 0.034899495542049407, 600, 100, 1), -- Nagrand - Heavy Fel Iron Chest (181800) 2
(@OGUID + 4, 181800, 530, 1, 1, -2265.34375, 6231.234375, 41.86620330810546875, -1.43116986751556396, 0, 0, 0.656058967113494873, -0.75470966100692749, 600, 100, 1), -- Nagrand - Heavy Fel Iron Chest (181800) 2
(@OGUID + 5, 181800, 530, 1, 1, -2539.51416015625, 6175.89306640625, 59.93903350830078125, -0.68067866563796997, 0, 0, 0.333806991577148437, -0.94264143705368041, 600, 100, 1), -- Nagrand - Heavy Fel Iron Chest (181800) 2
(@OGUID + 6, 181800, 530, 1, 1, -2353.7587890625, 6100.978515625, 62.62039566040039062, 1.500983238220214843, 0, 0, 0.681998372077941894, 0.731353700160980224, 600, 100, 1), -- Nagrand - Heavy Fel Iron Chest (181800) 2
(@OGUID + 7, 181802, 530, 1, 1, -3017.349365234375, 6515.1298828125, 99.1902008056640625, 0.767944812774658203, 0, 0, 0.374606579542160034, 0.927183866500854492, 600, 100, 1), -- Nagrand - Adamantite Bound Chest (181802) 1
(@OGUID + 8, 181802, 530, 1, 1, -2893.95751953125, 6456.36181640625, 101.5513763427734375, 1.48352813720703125, 0, 0, 0.675589561462402343, 0.737277925014495849, 600, 100, 1), -- Nagrand - Adamantite Bound Chest (181802) 1
(@OGUID + 9, 181802, 530, 1, 1, -3003.697998046875, 6353.83837890625, 96.3302764892578125, 0.925023853778839111, 0, 0, 0.446197509765625, 0.894934535026550292, 600, 100, 1), -- Nagrand - Adamantite Bound Chest (181802) 1
(@OGUID + 10, 181802, 530, 1, 1, -696.648193359375, 7737.7177734375, 80.77086639404296875, 1.378810048103332519, 0, 0, 0.636078178882598876, 0.771624624729156494, 600, 100, 1), -- Nagrand - Adamantite Bound Chest (181802) 2
(@OGUID + 11, 181802, 530, 1, 1, -778.9058837890625, 7602.20849609375, 48.64903640747070312, -1.3439033031463623, 0, 0, 0.622514545917510986, -0.78260821104049682, 600, 100, 1), -- Nagrand - Adamantite Bound Chest (181802) 2
(@OGUID + 12, 181802, 530, 1, 1, -854.36102294921875, 7695.24658203125, 37.34705352783203125, -0.069813072681427, 0, 0, 0.034899450838565826, -0.9993908405303955, 600, 100, 1), -- Nagrand - Adamantite Bound Chest (181802) 2
(@OGUID + 13, 181802, 530, 1, 1, -1517.3785400390625, 8595.9580078125, 7.259799003601074218, -1.51843619346618652, 0, 0, 0.6883544921875, -0.72537446022033691, 600, 100, 1), -- Nagrand - Adamantite Bound Chest (181802) 3
(@OGUID + 14, 181802, 530, 1, 1, -1434.1517333984375, 8549.072265625, 13.73264312744140625, -0.97738301753997802, 0, 0, -0.46947097778320312, 0.882947921752929687, 600, 100, 1), -- Nagrand - Adamantite Bound Chest (181802) 3
(@OGUID + 15, 181802, 530, 1, 1, -1467.2720947265625, 8437.0107421875, -0.02955400012433528, 2.216565132141113281, 0, 0, 0.894933700561523437, 0.44619917869567871, 600, 100, 1), -- Nagrand - Adamantite Bound Chest (181802) 3
(@OGUID + 16, 181802, 530, 1, 1, -845.11956787109375, 8853.498046875, 185.3627777099609375, 0.523598790168762207, 0, 0, 0.258819043636322021, 0.965925812721252441, 600, 100, 1), -- Nagrand - Adamantite Bound Chest (181802) 4
(@OGUID + 17, 181802, 530, 1, 1, -1032.3099365234375, 9017.96484375, 93.42046356201171875, -0.69813191890716552, 0, 0, 0.342020213603973388, -0.93969261646270751, 600, 100, 1), -- Nagrand - Adamantite Bound Chest (181802) 4
(@OGUID + 18, 181802, 530, 1, 1, -892.78851318359375, 8700.732421875, 251.5986328125, -0.19198516011238098, 0, 0, -0.09584522247314453, 0.995396256446838378, 600, 100, 1), -- Nagrand - Adamantite Bound Chest (181802) 4
(@OGUID + 19, 181804, 530, 1, 1, -2695.458251953125, 8380.1142578125, -88.6677322387695312, 3.124123334884643554, 0, 0, 0.99996185302734375, 0.008734640665352344, 600, 100, 1), -- Nagrand - Felsteel Chest (181804) 1
(@OGUID + 20, 181804, 530, 1, 1, -2766.1220703125, 8310.529296875, -88.6677398681640625, 1.570795774459838867, 0, 0, 0.707106590270996093, 0.707106947898864746, 600, 100, 1), -- Nagrand - Felsteel Chest (181804) 1
(@OGUID + 21, 181804, 530, 1, 1, -2740.918212890625, 8282.552734375, -77.6349563598632812, 5.462882041931152343, 0, 0, -0.39874839782714843, 0.917060375213623046, 600, 100, 1), -- Nagrand - Felsteel Chest (181804) 1
(@OGUID + 22, 181804, 530, 1, 1, -2674.088134765625, 8345.5927734375, -77.6625595092773437, 4.782202720642089843, 0, 0, -0.68199825286865234, 0.731353819370269775, 600, 100, 1), -- Nagrand - Felsteel Chest (181804) 1
(@OGUID + 23, 181804, 530, 1, 1, -1551.8785400390625, 9718.1181640625, 202.45166015625, 0.401425689458847045, 0, 0, 0.199367925524711608, 0.979924678802490234, 600, 100, 1), -- Nagrand - Felsteel Chest (181804) 2
(@OGUID + 24, 181804, 530, 1, 1, -1376.826171875, 9719.53125, 205.3067474365234375, -2.75762009620666503, 0, 0, 0.981627166271209716, -0.19080902636051177, 600, 100, 1), -- Nagrand - Felsteel Chest (181804) 2
(@OGUID + 25, 181804, 530, 1, 1, -1379.5390625, 9576.8876953125, 205.5521392822265625, 2.548179388046264648, 0, 0, 0.956304550170898437, 0.292372345924377441, 600, 100, 1), -- Nagrand - Felsteel Chest (181804) 2
(@OGUID + 26, 181804, 530, 1, 1, -1464.1102294921875, 9858.166015625, 200.5944366455078125, -1.62315571308135986, 0, 0, -0.72537422180175781, 0.688354730606079101, 600, 100, 1); -- Nagrand - Felsteel Chest (181804) 2

-- Existing spawns
UPDATE `gameobject` SET `spawntimesecs` = 600 WHERE `id` IN (181800, 181802) AND `guid` IN (30430, 85698, 85869, 85871, 85872);

DELETE FROM `pool_template` WHERE `entry` BETWEEN @POOL + 0 AND @POOL + 7;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(@POOL + 0, 1, 'Nagrand - Heavy Fel Iron Chest (181800) 1'),
(@POOL + 1, 1, 'Nagrand - Heavy Fel Iron Chest (181800) 2'),
(@POOL + 2, 1, 'Nagrand - Adamantite Bound Chest (181802) 1'),
(@POOL + 3, 1, 'Nagrand - Adamantite Bound Chest (181802) 2'),
(@POOL + 4, 1, 'Nagrand - Adamantite Bound Chest (181802) 3'),
(@POOL + 5, 1, 'Nagrand - Adamantite Bound Chest (181802) 4'),
(@POOL + 6, 1, 'Nagrand - Felsteel Chest (181804) 1'),
(@POOL + 7, 1, 'Nagrand - Felsteel Chest (181804) 2');

DELETE FROM `pool_gameobject` WHERE `guid` IN (30430, 85698, 85869, 85871, 85872) OR `guid` BETWEEN @OGUID + 0 AND @OGUID + 26;
INSERT INTO `pool_gameobject` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(85698, @POOL + 0, 0, 'Nagrand - Heavy Fel Iron Chest (181800) 1'),
(@OGUID + 0, @POOL + 0, 0, 'Nagrand - Heavy Fel Iron Chest (181800) 1'),
(@OGUID + 1, @POOL + 0, 0, 'Nagrand - Heavy Fel Iron Chest (181800) 1'),
(@OGUID + 2, @POOL + 0, 0, 'Nagrand - Heavy Fel Iron Chest (181800) 1'),
(@OGUID + 3, @POOL + 1, 0, 'Nagrand - Heavy Fel Iron Chest (181800) 2'),
(@OGUID + 4, @POOL + 1, 0, 'Nagrand - Heavy Fel Iron Chest (181800) 2'),
(@OGUID + 5, @POOL + 1, 0, 'Nagrand - Heavy Fel Iron Chest (181800) 2'),
(@OGUID + 6, @POOL + 1, 0, 'Nagrand - Heavy Fel Iron Chest (181800) 2'),
(@OGUID + 7, @POOL + 2, 0, 'Nagrand - Adamantite Bound Chest (181802) 1'),
(@OGUID + 8, @POOL + 2, 0, 'Nagrand - Adamantite Bound Chest (181802) 1'),
(30430, @POOL + 2, 0, 'Nagrand - Adamantite Bound Chest (181802) 1'),
(@OGUID + 9, @POOL + 2, 0, 'Nagrand - Adamantite Bound Chest (181802) 1'),
(@OGUID + 10, @POOL + 3, 0, 'Nagrand - Adamantite Bound Chest (181802) 2'),
(@OGUID + 11, @POOL + 3, 0, 'Nagrand - Adamantite Bound Chest (181802) 2'),
(85869, @POOL + 3, 0, 'Nagrand - Adamantite Bound Chest (181802) 2'),
(@OGUID + 12, @POOL + 3, 0, 'Nagrand - Adamantite Bound Chest (181802) 2'),
(@OGUID + 13, @POOL + 4, 0, 'Nagrand - Adamantite Bound Chest (181802) 3'),
(85872, @POOL + 4, 0, 'Nagrand - Adamantite Bound Chest (181802) 3'),
(@OGUID + 14, @POOL + 4, 0, 'Nagrand - Adamantite Bound Chest (181802) 3'),
(@OGUID + 15, @POOL + 4, 0, 'Nagrand - Adamantite Bound Chest (181802) 3'),
(@OGUID + 16, @POOL + 5, 0, 'Nagrand - Adamantite Bound Chest (181802) 4'),
(@OGUID + 17, @POOL + 5, 0, 'Nagrand - Adamantite Bound Chest (181802) 4'),
(@OGUID + 18, @POOL + 5, 0, 'Nagrand - Adamantite Bound Chest (181802) 4'),
(85871, @POOL + 5, 0, 'Nagrand - Adamantite Bound Chest (181802) 4'),
(@OGUID + 19, @POOL + 6, 0, 'Nagrand - Felsteel Chest (181804) 1'),
(@OGUID + 20, @POOL + 6, 0, 'Nagrand - Felsteel Chest (181804) 1'),
(@OGUID + 21, @POOL + 6, 0, 'Nagrand - Felsteel Chest (181804) 1'),
(@OGUID + 22, @POOL + 6, 0, 'Nagrand - Felsteel Chest (181804) 1'),
(@OGUID + 23, @POOL + 7, 0, 'Nagrand - Felsteel Chest (181804) 2'),
(@OGUID + 24, @POOL + 7, 0, 'Nagrand - Felsteel Chest (181804) 2'),
(@OGUID + 25, @POOL + 7, 0, 'Nagrand - Felsteel Chest (181804) 2'),
(@OGUID + 26, @POOL + 7, 0, 'Nagrand - Felsteel Chest (181804) 2');

-- Blade's Edge Mountains
SET @OGUID := 12302;
SET @POOL := 16471;

-- Missing spawns
DELETE FROM `gameobject` WHERE `id` IN (181800, 181802) AND `guid` BETWEEN @OGUID + 0 AND @OGUID + 26;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(@OGUID + 0, 181800, 530, 1, 1, 1700.119140625, 6259.63720703125, 2.209908962249755859, 2.338739633560180664, 0, 0, 0.920504570007324218, 0.3907318115234375, 600, 100, 1), -- Blade's Edge Mountains - Heavy Fel Iron Chest (181800) 1
(@OGUID + 1, 181800, 530, 1, 1, 1460.7633056640625, 6459.73291015625, -10.3322057723999023, 1.274088263511657714, 0, 0, 0.594821929931640625, 0.80385744571685791, 600, 100, 1), -- Blade's Edge Mountains - Heavy Fel Iron Chest (181800) 1
(@OGUID + 2, 181800, 530, 1, 1, 2723.072021484375, 5417.9833984375, 136.77923583984375, 0.680676698684692382, 0, 0, 0.333806037902832031, 0.942641794681549072, 600, 100, 1), -- Blade's Edge Mountains - Heavy Fel Iron Chest (181800) 2
(@OGUID + 3, 181800, 530, 1, 1, 3036.93798828125, 5713.65478515625, 144.7516326904296875, 0.296705186367034912, 0, 0, 0.147809028625488281, 0.989015936851501464, 600, 100, 1), -- Blade's Edge Mountains - Heavy Fel Iron Chest (181800) 2
(@OGUID + 4, 181800, 530, 1, 1, 3204.733642578125, 5302.6298828125, 177.0395050048828125, 2.338739633560180664, 0, 0, 0.920504570007324218, 0.3907318115234375, 600, 100, 1), -- Blade's Edge Mountains - Heavy Fel Iron Chest (181800) 2
(@OGUID + 5, 181800, 530, 1, 1, 3418.599365234375, 5825.09765625, 2.3140869140625, -1.83259487152099609, 0, 0, -0.79335308074951171, 0.608761727809906005, 600, 100, 1), -- Blade's Edge Mountains - Heavy Fel Iron Chest (181800) 3
(@OGUID + 6, 181800, 530, 1, 1, 3200.037109375, 5687.275390625, -0.46824100613594055, 0.959929943084716796, 0, 0, 0.461748123168945312, 0.887011110782623291, 600, 100, 1), -- Blade's Edge Mountains - Heavy Fel Iron Chest (181800) 3
(@OGUID + 7, 181800, 530, 1, 1, 3476.9609375, 5432.09033203125, 141.333831787109375, 3.141592741012573242, 0, 0, -1, 0, 600, 100, 1), -- Blade's Edge Mountains - Heavy Fel Iron Chest (181800) 3
(@OGUID + 8, 181800, 530, 1, 1, 3534.08642578125, 5822.52734375, 2.963829994201660156, 4.660029888153076171, 0, 0, -0.72537422180175781, 0.688354730606079101, 600, 100, 1), -- Blade's Edge Mountains - Heavy Fel Iron Chest (181800) 3
(@OGUID + 9, 181800, 530, 1, 1, 2452.432861328125, 6554.80810546875, 2.599066972732543945, 1.082102894783020019, 0, 0, 0.51503753662109375, 0.857167601585388183, 600, 100, 1), -- Blade's Edge Mountains - Heavy Fel Iron Chest (181800) 4
(@OGUID + 10, 181800, 530, 1, 1, 2346.27294921875, 6736.5458984375, 17.57286262512207031, -0.94247663021087646, 0, 0, -0.45398998260498046, 0.891006767749786376, 600, 100, 1), -- Blade's Edge Mountains - Heavy Fel Iron Chest (181800) 4
(@OGUID + 11, 181800, 530, 1, 1, 2520.619873046875, 6697.7919921875, 3.471218109130859375, 4.869470596313476562, 0, 0, -0.64944744110107421, 0.760406434535980224, 600, 100, 1), -- Blade's Edge Mountains - Heavy Fel Iron Chest (181800) 4
(@OGUID + 12, 181800, 530, 1, 1, 2331.809814453125, 6531.8310546875, 3.460282087326049804, 0.15707901120185852, 0, 0, 0.078458786010742187, 0.996917366981506347, 600, 100, 1), -- Blade's Edge Mountains - Heavy Fel Iron Chest (181800) 4
(@OGUID + 13, 181802, 530, 1, 1, 1641.2720947265625, 4583.1181640625, 139.296478271484375, 1.134464025497436523, 0, 0, 0.537299633026123046, 0.84339141845703125, 600, 100, 1), -- Blade's Edge Mountains - Adamantite Bound Chest (181802) 1
(@OGUID + 14, 181802, 530, 1, 1, 1746.40869140625, 4605.55712890625, 145.10205078125, 1.553341388702392578, 0, 0, 0.700908660888671875, 0.713251054286956787, 600, 100, 1), -- Blade's Edge Mountains - Adamantite Bound Chest (181802) 1
(@OGUID + 15, 181802, 530, 1, 1, 1650.3333740234375, 5084.921875, 174.6880645751953125, 4.433136463165283203, 0, 0, -0.79863548278808593, 0.60181504487991333, 600, 100, 1), -- Blade's Edge Mountains - Adamantite Bound Chest (181802) 1
(@OGUID + 16, 181802, 530, 1, 1, 1687.5364990234375, 4946.16455078125, 170.3074951171875, 5.183629035949707031, 0, 0, -0.52249813079833984, 0.852640450000762939, 600, 100, 1), -- Blade's Edge Mountains - Adamantite Bound Chest (181802) 1
(@OGUID + 17, 181802, 530, 1, 1, 2445.49609375, 5625.65380859375, 266.6024169921875, 1.099556446075439453, 0, 0, 0.522498130798339843, 0.852640450000762939, 600, 100, 1), -- Blade's Edge Mountains - Adamantite Bound Chest (181802) 2
(@OGUID + 18, 181802, 530, 1, 1, 2562.750732421875, 6222.8369140625, 11.99758815765380859, 1.099556446075439453, 0, 0, 0.522498130798339843, 0.852640450000762939, 600, 100, 1), -- Blade's Edge Mountains - Adamantite Bound Chest (181802) 2
(@OGUID + 19, 181802, 530, 1, 1, 2437.5107421875, 5740.12109375, 272.2042236328125, 3.298687219619750976, 0, 0, -0.99691677093505859, 0.078466430306434631, 600, 100, 1), -- Blade's Edge Mountains - Adamantite Bound Chest (181802) 2
(@OGUID + 20, 181802, 530, 1, 1, 2250.25048828125, 6325.60400390625, 2.140845060348510742, 1.954769015312194824, 0, 0, 0.829037666320800781, 0.559192776679992675, 600, 100, 1), -- Blade's Edge Mountains - Adamantite Bound Chest (181802) 2
(@OGUID + 21, 181802, 530, 1, 1, 3607.977294921875, 7125.1591796875, 140.4459381103515625, -0.03490625321865081, 0, 0, -0.01745223999023437, 0.999847710132598876, 600, 100, 1), -- Blade's Edge Mountains - Adamantite Bound Chest (181802) 3
(@OGUID + 22, 181802, 530, 1, 1, 3648.2001953125, 6539.607421875, 155.113555908203125, 0.698131501674652099, 0, 0, 0.342020034790039062, 0.939692676067352294, 600, 100, 1), -- Blade's Edge Mountains - Adamantite Bound Chest (181802) 3
(@OGUID + 23, 181802, 530, 1, 1, 3418.220458984375, 6703.927734375, 204.3826904296875, 0.418878614902496337, 0, 0, 0.207911491394042968, 0.978147625923156738, 600, 100, 1), -- Blade's Edge Mountains - Adamantite Bound Chest (181802) 3
(@OGUID + 24, 181802, 530, 1, 1, 3605.15576171875, 7248.755859375, 136.9875030517578125, 5.89921426773071289, 0, 0, -0.19080829620361328, 0.981627285480499267, 600, 100, 1), -- Blade's Edge Mountains - Adamantite Bound Chest (181802) 3
(@OGUID + 25, 181802, 530, 1, 1, 3783.60888671875, 6743.76953125, 170.4188385009765625, 1.256635904312133789, 0, 0, 0.587784767150878906, 0.809017360210418701, 600, 100, 1), -- Blade's Edge Mountains - Adamantite Bound Chest (181802) 3
(@OGUID + 26, 181802, 530, 1, 1, 3535.975341796875, 6640.22900390625, 175.8717803955078125, 4.48549652099609375, 0, 0, -0.7826080322265625, 0.622514784336090087, 600, 100, 1); -- Blade's Edge Mountains - Adamantite Bound Chest (181802) 3

-- Existing spawns
UPDATE `gameobject` SET `spawntimesecs` = 600 WHERE `id` IN (181800, 181802) AND `guid` IN (27610, 28297, 85703, 85854, 85855, 85857);

DELETE FROM `pool_template` WHERE `entry` BETWEEN @POOL + 0 AND @POOL + 6;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(@POOL + 0, 1, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 1'),
(@POOL + 1, 1, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 2'),
(@POOL + 2, 1, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 3'),
(@POOL + 3, 1, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 4'),
(@POOL + 4, 1, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 1'),
(@POOL + 5, 1, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 2'),
(@POOL + 6, 1, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 3');

DELETE FROM `pool_gameobject` WHERE `guid` IN (27610, 28297, 85703, 85854, 85855, 85857) OR `guid` BETWEEN @OGUID + 0 AND @OGUID + 26;
INSERT INTO `pool_gameobject` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(85857, @POOL + 0, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 1'),
(@OGUID + 0, @POOL + 0, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 1'),
(85703, @POOL + 0, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 1'),
(@OGUID + 1, @POOL + 0, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 1'),
(@OGUID + 2, @POOL + 1, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 2'),
(85854, @POOL + 1, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 2'),
(@OGUID + 3, @POOL + 1, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 2'),
(@OGUID + 4, @POOL + 1, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 2'),
(@OGUID + 5, @POOL + 2, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 3'),
(@OGUID + 6, @POOL + 2, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 3'),
(@OGUID + 7, @POOL + 2, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 3'),
(27610, @POOL + 2, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 3'),
(@OGUID + 8, @POOL + 2, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 3'),
(@OGUID + 9, @POOL + 3, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 4'),
(@OGUID + 10, @POOL + 3, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 4'),
(@OGUID + 11, @POOL + 3, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 4'),
(85855, @POOL + 3, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 4'),
(@OGUID + 12, @POOL + 3, 0, 'Blade''s Edge Mountains - Heavy Fel Iron Chest (181800) 4'),
(@OGUID + 13, @POOL + 4, 0, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 1'),
(@OGUID + 14, @POOL + 4, 0, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 1'),
(@OGUID + 15, @POOL + 4, 0, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 1'),
(@OGUID + 16, @POOL + 4, 0, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 1'),
(28297, @POOL + 5, 0, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 2'),
(@OGUID + 17, @POOL + 5, 0, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 2'),
(@OGUID + 18, @POOL + 5, 0, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 2'),
(@OGUID + 19, @POOL + 5, 0, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 2'),
(@OGUID + 20, @POOL + 5, 0, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 2'),
(@OGUID + 21, @POOL + 6, 0, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 3'),
(@OGUID + 22, @POOL + 6, 0, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 3'),
(@OGUID + 23, @POOL + 6, 0, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 3'),
(@OGUID + 24, @POOL + 6, 0, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 3'),
(@OGUID + 25, @POOL + 6, 0, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 3'),
(@OGUID + 26, @POOL + 6, 0, 'Blade''s Edge Mountains - Adamantite Bound Chest (181802) 3');

-- Netherstorm
SET @OGUID := 13545;
SET @POOL := 16478;

-- Missing spawns
DELETE FROM `gameobject` WHERE `id` IN (181802, 181804) AND `guid` BETWEEN @OGUID + 0 AND @OGUID + 23;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(@OGUID + 0, 181802, 530, 1, 1, 4069.76220703125, 3915.966552734375, 189.426055908203125, 5.218535900115966796, 0, 0, -0.507537841796875, 0.861629426479339599, 600, 100, 1), -- Netherstorm - Adamantite Bound Chest (181802) 1
(@OGUID + 1, 181802, 530, 1, 1, 3986.144, 3774.41187, 122.96479, 2.4609127, 0, 0, 0.942641258, 0.333807558, 600, 100, 1), -- Netherstorm - Adamantite Bound Chest (181802) 1
(@OGUID + 2, 181802, 530, 1, 1, 4713.27490234375, 2353.895751953125, 199.9706573486328125, 5.916667938232421875, 0, 0, -0.18223476409912109, 0.98325502872467041, 600, 100, 1), -- Netherstorm - Adamantite Bound Chest (181802) 2
(@OGUID + 3, 181802, 530, 1, 1, 4734.3271484375, 2453.15625, 243.372772216796875, 1.221729278564453125, 0, 0, 0.573575973510742187, 0.819152355194091796, 600, 100, 1), -- Netherstorm - Adamantite Bound Chest (181802) 2
(@OGUID + 4, 181802, 530, 1, 1, 4522.68310546875, 2656.318603515625, 177.48077392578125, 0.541050612926483154, 0, 0, 0.267237663269042968, 0.96363067626953125, 600, 100, 1), -- Netherstorm - Adamantite Bound Chest (181802) 2
(@OGUID + 5, 181802, 530, 1, 1, 3413.678466796875, 3463.366455078125, 146.2521820068359375, 0.331612557172775268, 0, 0, 0.165047600865364074, 0.986285626888275146, 600, 100, 1), -- Netherstorm - Adamantite Bound Chest (181802) 3
(@OGUID + 6, 181802, 530, 1, 1, 2751.287841796875, 3108.2470703125, 156.6681671142578125, 0.959931075572967529, 0, 0, 0.461748600006103515, 0.887010812759399414, 600, 100, 1), -- Netherstorm - Adamantite Bound Chest (181802) 3
(@OGUID + 7, 181802, 530, 1, 1, 2749.610107421875, 3255.47607421875, 148.7259368896484375, -2.1118481159210205, 0, 0, -0.87035560607910156, 0.492423713207244873, 600, 100, 1), -- Netherstorm - Adamantite Bound Chest (181802) 3
(@OGUID + 8, 181802, 530, 1, 1, 2987.843017578125, 4234.65966796875, 160.8899688720703125, 0.174532920122146606, 0, 0, 0.087155736982822418, 0.996194720268249511, 600, 100, 1), -- Netherstorm - Adamantite Bound Chest (181802) 4
(@OGUID + 9, 181802, 530, 1, 1, 2768.54736328125, 4360.81591796875, 136.36492919921875, -1.04719758033752441, 0, 0, -0.5, 0.866025388240814208, 600, 100, 1), -- Netherstorm - Adamantite Bound Chest (181802) 4
(@OGUID + 10, 181802, 530, 1, 1, 2955.092041015625, 2271.69482421875, 161.7075042724609375, 2.460912704467773437, 0, 0, 0.942641258239746093, 0.333807557821273803, 600, 100, 1), -- Netherstorm - Adamantite Bound Chest (181802) 5
(@OGUID + 11, 181802, 530, 1, 1, 3107.092529296875, 2160.78369140625, 149.222198486328125, 1.48352813720703125, 0, 0, 0.675589561462402343, 0.737277925014495849, 600, 100, 1), -- Netherstorm - Adamantite Bound Chest (181802) 5
(@OGUID + 12, 181802, 530, 1, 1, 2942.94189453125, 2186.748046875, 165.3282470703125, -0.47123849391937255, 0, 0, -0.2334451675415039, 0.972369968891143798, 600, 100, 1), -- Netherstorm - Adamantite Bound Chest (181802) 5
(@OGUID + 13, 181802, 530, 1, 1, 2374.116455078125, 2586.360595703125, 135.7249908447265625, 0.209439516067504882, 0, 0, 0.104528464376926422, 0.994521915912628173, 600, 100, 1), -- Netherstorm - Adamantite Bound Chest (181802) 6
(@OGUID + 14, 181802, 530, 1, 1, 2506.833984375, 2746.741455078125, 132.1604156494140625, 6.021387100219726562, 0, 0, -0.13052558898925781, 0.991444945335388183, 600, 100, 1), -- Netherstorm - Adamantite Bound Chest (181802) 6
(@OGUID + 15, 181802, 530, 1, 1, 2463.23779296875, 2889.267333984375, 128.6967315673828125, 2.268925428390502929, 0, 0, 0.906307220458984375, 0.422619491815567016, 600, 100, 1), -- Netherstorm - Adamantite Bound Chest (181802) 6
(@OGUID + 16, 181804, 530, 1, 1, 3937.782958984375, 2145.042724609375, 236.388214111328125, 1.204277276992797851, 0, 0, 0.56640625, 0.824126183986663818, 600, 100, 1), -- Netherstorm - Felsteel Chest (181804) 1
(@OGUID + 17, 181804, 530, 1, 1, 3915.106689453125, 1777.5965576171875, 229.4708709716796875, 0.767943859100341796, 0, 0, 0.374606132507324218, 0.927184045314788818, 600, 100, 1), -- Netherstorm - Felsteel Chest (181804) 1
(@OGUID + 18, 181804, 530, 1, 1, 4047.737060546875, 2035.04541015625, 253.689971923828125, 0.471238493919372558, 0, 0, 0.233445167541503906, 0.972369968891143798, 600, 100, 1), -- Netherstorm - Felsteel Chest (181804) 1
(@OGUID + 19, 181804, 530, 1, 1, 4007.556884765625, 1879.2762451171875, 244.9474029541015625, 2.548179388046264648, 0, 0, 0.956304550170898437, 0.292372345924377441, 600, 100, 1), -- Netherstorm - Felsteel Chest (181804) 1
(@OGUID + 20, 181804, 530, 1, 1, 2453.780029296875, 2157.70703125, 100.8188629150390625, 3.054326534271240234, 0, 0, 0.999048233032226562, 0.043619260191917419, 600, 100, 1), -- Netherstorm - Felsteel Chest (181804) 2
(@OGUID + 21, 181804, 530, 1, 1, 2197.808837890625, 2388.118408203125, 102.9658203125, 2.164205789566040039, 0, 0, 0.882946968078613281, 0.469472706317901611, 600, 100, 1), -- Netherstorm - Felsteel Chest (181804) 2
(@OGUID + 22, 181804, 530, 1, 1, 2564.128173828125, 2115.068359375, 99.45189666748046875, 3.019413232803344726, 0, 0, 0.998134613037109375, 0.061051756143569946, 600, 100, 1), -- Netherstorm - Felsteel Chest (181804) 2
(@OGUID + 23, 181804, 530, 1, 1, 2301.862548828125, 2138.657470703125, 87.1421356201171875, 1.623155713081359863, 0, 0, 0.725374221801757812, 0.688354730606079101, 600, 100, 1); -- Netherstorm - Felsteel Chest (181804) 2

-- Existing spawns
UPDATE `gameobject` SET `spawntimesecs` = 600 WHERE `id` IN (181802) AND `guid` IN (28265, 32783, 32810, 85865, 85866, 85867, 85868, 85870);

DELETE FROM `pool_template` WHERE `entry` BETWEEN @POOL + 0 AND @POOL + 7;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(@POOL + 0, 1, 'Netherstorm - Adamantite Bound Chest (181802) 1'),
(@POOL + 1, 1, 'Netherstorm - Adamantite Bound Chest (181802) 2'),
(@POOL + 2, 1, 'Netherstorm - Adamantite Bound Chest (181802) 3'),
(@POOL + 3, 1, 'Netherstorm - Adamantite Bound Chest (181802) 4'),
(@POOL + 4, 1, 'Netherstorm - Adamantite Bound Chest (181802) 5'),
(@POOL + 5, 1, 'Netherstorm - Adamantite Bound Chest (181802) 6'),
(@POOL + 6, 1, 'Netherstorm - Felsteel Chest (181804) 1'),
(@POOL + 7, 1, 'Netherstorm - Felsteel Chest (181804) 2');

DELETE FROM `pool_gameobject` WHERE `guid` IN (28265, 32783, 32810, 85865, 85866, 85867, 85868, 85870) OR `guid` BETWEEN @OGUID + 0 AND @OGUID + 23;
INSERT INTO `pool_gameobject` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(28265, @POOL + 0, 0, 'Netherstorm - Adamantite Bound Chest (181802) 1'),
(85866, @POOL + 0, 0, 'Netherstorm - Adamantite Bound Chest (181802) 1'),
(@OGUID + 0, @POOL + 0, 0, 'Netherstorm - Adamantite Bound Chest (181802) 1'),
(@OGUID + 1, @POOL + 0, 0, 'Netherstorm - Adamantite Bound Chest (181802) 1'),
(32810, @POOL + 1, 0, 'Netherstorm - Adamantite Bound Chest (181802) 2'),
(@OGUID + 2, @POOL + 1, 0, 'Netherstorm - Adamantite Bound Chest (181802) 2'),
(@OGUID + 3, @POOL + 1, 0, 'Netherstorm - Adamantite Bound Chest (181802) 2'),
(@OGUID + 4, @POOL + 1, 0, 'Netherstorm - Adamantite Bound Chest (181802) 2'),
(@OGUID + 5, @POOL + 2, 0, 'Netherstorm - Adamantite Bound Chest (181802) 3'),
(@OGUID + 6, @POOL + 2, 0, 'Netherstorm - Adamantite Bound Chest (181802) 3'),
(@OGUID + 7, @POOL + 2, 0, 'Netherstorm - Adamantite Bound Chest (181802) 3'),
(85868, @POOL + 2, 0, 'Netherstorm - Adamantite Bound Chest (181802) 3'),
(@OGUID + 8, @POOL + 3, 0, 'Netherstorm - Adamantite Bound Chest (181802) 4'),
(85867, @POOL + 3, 0, 'Netherstorm - Adamantite Bound Chest (181802) 4'),
(@OGUID + 9, @POOL + 3, 0, 'Netherstorm - Adamantite Bound Chest (181802) 4'),
(32783, @POOL + 3, 0, 'Netherstorm - Adamantite Bound Chest (181802) 4'),
(@OGUID + 10, @POOL + 4, 0, 'Netherstorm - Adamantite Bound Chest (181802) 5'),
(@OGUID + 11, @POOL + 4, 0, 'Netherstorm - Adamantite Bound Chest (181802) 5'),
(@OGUID + 12, @POOL + 4, 0, 'Netherstorm - Adamantite Bound Chest (181802) 5'),
(85870, @POOL + 4, 0, 'Netherstorm - Adamantite Bound Chest (181802) 5'),
(@OGUID + 13, @POOL + 5, 0, 'Netherstorm - Adamantite Bound Chest (181802) 6'),
(85865, @POOL + 5, 0, 'Netherstorm - Adamantite Bound Chest (181802) 6'),
(@OGUID + 14, @POOL + 5, 0, 'Netherstorm - Adamantite Bound Chest (181802) 6'),
(@OGUID + 15, @POOL + 5, 0, 'Netherstorm - Adamantite Bound Chest (181802) 6'),
(@OGUID + 16, @POOL + 6, 0, 'Netherstorm - Felsteel Chest (181804) 1'),
(@OGUID + 17, @POOL + 6, 0, 'Netherstorm - Felsteel Chest (181804) 1'),
(@OGUID + 18, @POOL + 6, 0, 'Netherstorm - Felsteel Chest (181804) 1'),
(@OGUID + 19, @POOL + 6, 0, 'Netherstorm - Felsteel Chest (181804) 1'),
(@OGUID + 20, @POOL + 7, 0, 'Netherstorm - Felsteel Chest (181804) 2'),
(@OGUID + 21, @POOL + 7, 0, 'Netherstorm - Felsteel Chest (181804) 2'),
(@OGUID + 22, @POOL + 7, 0, 'Netherstorm - Felsteel Chest (181804) 2'),
(@OGUID + 23, @POOL + 7, 0, 'Netherstorm - Felsteel Chest (181804) 2');

-- Shadowmoon Valley
SET @OGUID := 19618;
SET @POOL := 16486;

-- Missing spawns
DELETE FROM `gameobject` WHERE `id` IN (181802, 181804) AND `guid` BETWEEN @OGUID + 0 AND @OGUID + 26;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(@OGUID + 0, 181802, 530, 1, 1, -2892.909423828125, 1658.847900390625, 57.14654541015625, 4.712388992309570312, 0, 0, 0.707106769084930419, -0.70710676908493041, 600, 100, 1), -- Shadowmoon Valley - Adamantite Bound Chest (181802) 1
(@OGUID + 1, 181802, 530, 1, 1, -3071.2041015625, 1588.128662109375, 56.83472824096679687, 1.204277276992797851, 0, 0, 0.56640625, 0.824126183986663818, 600, 100, 1), -- Shadowmoon Valley - Adamantite Bound Chest (181802) 1
(@OGUID + 2, 181802, 530, 1, 1, -3011.70458984375, 1650.5643310546875, 69.00327301025390625, 1.675513744354248046, 0, 0, 0.743144035339355468, 0.669131457805633544, 600, 100, 1), -- Shadowmoon Valley - Adamantite Bound Chest (181802) 1
(@OGUID + 3, 181802, 530, 1, 1, -3004.9267578125, 1777.42626953125, 75.275421142578125, 5.253442287445068359, 0, 0, -0.49242305755615234, 0.870355963706970214, 600, 100, 1), -- Shadowmoon Valley - Adamantite Bound Chest (181802) 1
(@OGUID + 4, 181802, 530, 1, 1, -3336.882080078125, 2116.51416015625, 102.3928680419921875, -3.07177948951721191, 0, 0, 0.999390840530395507, -0.03489946201443672, 600, 100, 1), -- Shadowmoon Valley - Adamantite Bound Chest (181802) 2
(@OGUID + 5, 181802, 530, 1, 1, -3533.84326171875, 2174.154541015625, 34.60060882568359375, -0.89011794328689575, 0, 0, 0.430511116981506347, -0.90258526802062988, 600, 100, 1), -- Shadowmoon Valley - Adamantite Bound Chest (181802) 2
(@OGUID + 6, 181802, 530, 1, 1, -3443.4755859375, 2056.34814453125, 15.63351917266845703, 0.872664630413055419, 0, 0, 0.422618269920349121, 0.906307756900787353, 600, 100, 1), -- Shadowmoon Valley - Adamantite Bound Chest (181802) 2
(@OGUID + 7, 181802, 530, 1, 1, -4086.6494140625, 2507.344970703125, 140.0176239013671875, 0.541052043437957763, 0, 0, 0.267238378524780273, 0.963630437850952148, 600, 100, 1), -- Shadowmoon Valley - Adamantite Bound Chest (181802) 3
(@OGUID + 8, 181802, 530, 1, 1, -3858.161376953125, 2623.009765625, 92.0081939697265625, -0.97738301753997802, 0, 0, -0.46947097778320312, 0.882947921752929687, 600, 100, 1), -- Shadowmoon Valley - Adamantite Bound Chest (181802) 3
(@OGUID + 9, 181802, 530, 1, 1, -3711.517822265625, 2707.8779296875, 108.4538803100585937, 3.857182979583740234, 0, 0, -0.93667125701904296, 0.350209832191467285, 600, 100, 1), -- Shadowmoon Valley - Adamantite Bound Chest (181802) 3
(@OGUID + 10, 181802, 530, 1, 1, -4524.8955078125, 1720.2120361328125, 174.7808837890625, -2.09439492225646972, 0, 0, 0.866025388240814208, -0.50000005960464477, 600, 100, 1), -- Shadowmoon Valley - Adamantite Bound Chest (181802) 4
(@OGUID + 11, 181802, 530, 1, 1, -4351.0234375, 1719.6011962890625, 156.8810882568359375, -2.00712847709655761, 0, 0, -0.84339141845703125, 0.537299633026123046, 600, 100, 1), -- Shadowmoon Valley - Adamantite Bound Chest (181802) 4
(@OGUID + 12, 181802, 530, 1, 1, -4546.96630859375, 1622.2001953125, 174.891204833984375, 0.959929943084716796, 0, 0, 0.461748123168945312, 0.887011110782623291, 600, 100, 1), -- Shadowmoon Valley - Adamantite Bound Chest (181802) 4
(@OGUID + 13, 181802, 530, 1, 1, -4444.095703125, 1571.0078125, 165.0697784423828125, 1.448621988296508789, 0, 0, 0.662619590759277343, 0.748956084251403808, 600, 100, 1), -- Shadowmoon Valley - Adamantite Bound Chest (181802) 4
(@OGUID + 14, 181804, 530, 1, 1, -2708.026123046875, 1385.5250244140625, 38.58021926879882812, 0.471238881349563598, 0, 0, 0.233445361256599426, 0.972369909286499023, 600, 100, 1), -- Shadowmoon Valley - Felsteel Chest (181804) 1
(@OGUID + 15, 181804, 530, 1, 1, -2721.65478515625, 1268.466552734375, 33.27572250366210937, 3.735006093978881835, 0, 0, -0.95630455017089843, 0.292372345924377441, 600, 100, 1), -- Shadowmoon Valley - Felsteel Chest (181804) 1
(@OGUID + 16, 181804, 530, 1, 1, -2791.423095703125, 1151.533203125, 7.122560024261474609, 0.645771682262420654, 0, 0, 0.317304611206054687, 0.948323667049407958, 600, 100, 1), -- Shadowmoon Valley - Felsteel Chest (181804) 1
(@OGUID + 17, 181804, 530, 1, 1, -3302.917236328125, 924.60418701171875, 36.99480056762695312, 1.361356139183044433, 0, 0, 0.629320144653320312, 0.77714616060256958, 600, 100, 1), -- Shadowmoon Valley - Felsteel Chest (181804) 2
(@OGUID + 18, 181804, 530, 1, 1, -3202.201904296875, 1067.463134765625, 68.60114288330078125, 1.605701684951782226, 0, 0, 0.719339370727539062, 0.694658815860748291, 600, 100, 1), -- Shadowmoon Valley - Felsteel Chest (181804) 2
(@OGUID + 19, 181804, 530, 1, 1, -3264.170654296875, 934.05340576171875, 43.21456146240234375, 5.95157480239868164, 0, 0, -0.16504669189453125, 0.986285746097564697, 600, 100, 1), -- Shadowmoon Valley - Felsteel Chest (181804) 2
(@OGUID + 20, 181804, 530, 1, 1, -3312.53271484375, 1012.60418701171875, 49.70179367065429687, 1.047197580337524414, 0, 0, 0.5, 0.866025388240814208, 600, 100, 1), -- Shadowmoon Valley - Felsteel Chest (181804) 2
(@OGUID + 21, 181804, 530, 1, 1, -3375.247314453125, 267.753692626953125, 104.0136489868164062, 2.513274192810058593, 0, 0, 0.951056540012359619, 0.309016972780227661, 600, 100, 1), -- Shadowmoon Valley - Felsteel Chest (181804) 3
(@OGUID + 22, 181804, 530, 1, 1, -3204.25390625, 431.4464111328125, 103.9305572509765625, -3.07176661491394042, 0, 0, -0.9993906021118164, 0.034906134009361267, 600, 100, 1), -- Shadowmoon Valley - Felsteel Chest (181804) 3
(@OGUID + 23, 181804, 530, 1, 1, -3290.04761, 253.840286, 120.477943, 3.76991153, 0, 0, -0.9510565, 0.309017122, 600, 100, 1), -- Shadowmoon Valley - Felsteel Chest (181804) 3
(@OGUID + 24, 181804, 530, 1, 1, -3230.486328125, 370.513671875, 119.945892333984375, 2.460912704467773437, 0, 0, 0.942641258239746093, 0.333807557821273803, 600, 100, 1), -- Shadowmoon Valley - Felsteel Chest (181804) 3
(@OGUID + 25, 181804, 530, 1, 1, -3847.0126953125, 573.666015625, 72.067169189453125, -1.13446295261383056, 0, 0, -0.53729915618896484, 0.843391716480255126, 600, 100, 1), -- Shadowmoon Valley - Felsteel Chest (181804) 4
(@OGUID + 26, 181804, 530, 1, 1, -3758.737060546875, 256.527130126953125, 104.1307907104492187, 1.012289404869079589, 0, 0, 0.484808921813964843, 0.87462007999420166, 600, 100, 1); -- Shadowmoon Valley - Felsteel Chest (181804) 4

-- Existing spawns
UPDATE `gameobject` SET `spawntimesecs` = 600 WHERE `id` IN (181802, 181804) AND `guid` IN (35344, 85715, 85716, 85811, 100315);

DELETE FROM `pool_template` WHERE `entry` BETWEEN @POOL + 0 AND @POOL + 7;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(@POOL + 0, 1, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 1'),
(@POOL + 1, 1, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 2'),
(@POOL + 2, 1, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 3'),
(@POOL + 3, 1, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 4'),
(@POOL + 4, 1, 'Shadowmoon Valley - Felsteel Chest (181804) 1'),
(@POOL + 5, 1, 'Shadowmoon Valley - Felsteel Chest (181804) 2'),
(@POOL + 6, 1, 'Shadowmoon Valley - Felsteel Chest (181804) 3'),
(@POOL + 7, 1, 'Shadowmoon Valley - Felsteel Chest (181804) 4');

DELETE FROM `pool_gameobject` WHERE `guid` IN (35344, 85715, 85716, 85811, 100315) OR `guid` BETWEEN @OGUID + 0 AND @OGUID + 26;
INSERT INTO `pool_gameobject` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(@OGUID + 0, @POOL + 0, 0, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 1'),
(@OGUID + 1, @POOL + 0, 0, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 1'),
(@OGUID + 2, @POOL + 0, 0, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 1'),
(@OGUID + 3, @POOL + 0, 0, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 1'),
(@OGUID + 4, @POOL + 1, 0, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 2'),
(@OGUID + 5, @POOL + 1, 0, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 2'),
(@OGUID + 6, @POOL + 1, 0, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 2'),
(85811, @POOL + 1, 0, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 2'),
(85715, @POOL + 2, 0, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 3'),
(@OGUID + 7, @POOL + 2, 0, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 3'),
(@OGUID + 8, @POOL + 2, 0, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 3'),
(@OGUID + 9, @POOL + 2, 0, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 3'),
(@OGUID + 10, @POOL + 3, 0, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 4'),
(@OGUID + 11, @POOL + 3, 0, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 4'),
(@OGUID + 12, @POOL + 3, 0, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 4'),
(@OGUID + 13, @POOL + 3, 0, 'Shadowmoon Valley - Adamantite Bound Chest (181802) 4'),
(@OGUID + 14, @POOL + 4, 0, 'Shadowmoon Valley - Felsteel Chest (181804) 1'),
(100315, @POOL + 4, 0, 'Shadowmoon Valley - Felsteel Chest (181804) 1'),
(@OGUID + 15, @POOL + 4, 0, 'Shadowmoon Valley - Felsteel Chest (181804) 1'),
(@OGUID + 16, @POOL + 4, 0, 'Shadowmoon Valley - Felsteel Chest (181804) 1'),
(@OGUID + 17, @POOL + 5, 0, 'Shadowmoon Valley - Felsteel Chest (181804) 2'),
(@OGUID + 18, @POOL + 5, 0, 'Shadowmoon Valley - Felsteel Chest (181804) 2'),
(@OGUID + 19, @POOL + 5, 0, 'Shadowmoon Valley - Felsteel Chest (181804) 2'),
(@OGUID + 20, @POOL + 5, 0, 'Shadowmoon Valley - Felsteel Chest (181804) 2'),
(@OGUID + 21, @POOL + 6, 0, 'Shadowmoon Valley - Felsteel Chest (181804) 3'),
(@OGUID + 22, @POOL + 6, 0, 'Shadowmoon Valley - Felsteel Chest (181804) 3'),
(@OGUID + 23, @POOL + 6, 0, 'Shadowmoon Valley - Felsteel Chest (181804) 3'),
(@OGUID + 24, @POOL + 6, 0, 'Shadowmoon Valley - Felsteel Chest (181804) 3'),
(35344, @POOL + 7, 0, 'Shadowmoon Valley - Felsteel Chest (181804) 4'),
(@OGUID + 25, @POOL + 7, 0, 'Shadowmoon Valley - Felsteel Chest (181804) 4'),
(@OGUID + 26, @POOL + 7, 0, 'Shadowmoon Valley - Felsteel Chest (181804) 4'),
(85716, @POOL + 7, 0, 'Shadowmoon Valley - Felsteel Chest (181804) 4');

-- Azuremyst Isle
SET @OGUID := 604;
SET @POOL := 16494;

-- Missing spawns
DELETE FROM `gameobject` WHERE `id` IN (2844) AND `guid` BETWEEN @OGUID + 0 AND @OGUID + 6;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(@OGUID + 0, 2844, 530, 1, 1, -3371.1328125, -12716.5361328125, 19.57845115661621093, -0.22689247131347656, 0, 0, -0.11320304870605468, 0.993571877479553222, 600, 100, 1), -- Azuremyst Isle - Tattered Chest (2844) 1
(@OGUID + 1, 2844, 530, 1, 1, -3099.85595703125, -12480.6591796875, 0.465005010366439819, 1.012289404869079589, 0, 0, 0.484808921813964843, 0.87462007999420166, 600, 100, 1), -- Azuremyst Isle - Tattered Chest (2844) 1
(@OGUID + 2, 2844, 530, 1, 1, -4600.736328125, -12871.3798828125, 6.40148019790649414, 2.303830623626708984, 0, 0, 0.913544654846191406, 0.406738430261611938, 600, 100, 1), -- Azuremyst Isle - Tattered Chest (2844) 2
(@OGUID + 3, 2844, 530, 1, 1, -4434.80810546875, -11967.896484375, 32.12919235229492187, 3.159062385559082031, 0, 0, -0.99996185302734375, 0.008734640665352344, 600, 100, 1), -- Azuremyst Isle - Tattered Chest (2844) 2
(@OGUID + 4, 2844, 530, 1, 1, -4826.92822265625, -11486.4384765625, -37.0933952331542968, 2.321286916732788085, 0, 0, 0.917059898376464843, 0.398749500513076782, 600, 100, 1), -- Azuremyst Isle - Tattered Chest (2844) 3
(@OGUID + 5, 2844, 530, 1, 1, -4481.47900390625, -11624.3408203125, 11.0514068603515625, 5.35816192626953125, 0, 0, -0.446197509765625, 0.894934535026550292, 600, 100, 1), -- Azuremyst Isle - Tattered Chest (2844) 3
(@OGUID + 6, 2844, 530, 1, 1, -5200.96875, -11046.71875, 26.86562156677246093, 0.575957298278808593, 0, 0, 0.284014701843261718, 0.958819925785064697, 600, 100, 1); -- Azuremyst Isle - Tattered Chest (2844) 4

-- Existing spawns
UPDATE `gameobject` SET `spawntimesecs` = 600 WHERE `id` IN (2844) AND `guid` IN (12093, 12094, 12095, 12096, 12097, 12098, 29908, 30474, 30513, 85814);

DELETE FROM `pool_template` WHERE `entry` BETWEEN @POOL + 0 AND @POOL + 3;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(@POOL + 0, 1, 'Azuremyst Isle - Tattered Chest (2844) 1'),
(@POOL + 1, 1, 'Azuremyst Isle - Tattered Chest (2844) 2'),
(@POOL + 2, 1, 'Azuremyst Isle - Tattered Chest (2844) 3'),
(@POOL + 3, 1, 'Azuremyst Isle - Tattered Chest (2844) 4');

DELETE FROM `pool_gameobject` WHERE `guid` IN (12093, 12094, 12095, 12096, 12097, 12098, 29908, 30474, 30513, 85814) OR `guid` BETWEEN @OGUID + 0 AND @OGUID + 6;
INSERT INTO `pool_gameobject` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(@OGUID + 0, @POOL + 0, 0, 'Azuremyst Isle - Tattered Chest (2844) 1'),
(@OGUID + 1, @POOL + 0, 0, 'Azuremyst Isle - Tattered Chest (2844) 1'),
(12094, @POOL + 0, 0, 'Azuremyst Isle - Tattered Chest (2844) 1'),
(12093, @POOL + 0, 0, 'Azuremyst Isle - Tattered Chest (2844) 1'),
(30474, @POOL + 1, 0, 'Azuremyst Isle - Tattered Chest (2844) 2'),
(29908, @POOL + 1, 0, 'Azuremyst Isle - Tattered Chest (2844) 2'),
(@OGUID + 2, @POOL + 1, 0, 'Azuremyst Isle - Tattered Chest (2844) 2'),
(@OGUID + 3, @POOL + 1, 0, 'Azuremyst Isle - Tattered Chest (2844) 2'),
(@OGUID + 4, @POOL + 2, 0, 'Azuremyst Isle - Tattered Chest (2844) 3'),
(12096, @POOL + 2, 0, 'Azuremyst Isle - Tattered Chest (2844) 3'),
(30513, @POOL + 2, 0, 'Azuremyst Isle - Tattered Chest (2844) 3'),
(85814, @POOL + 2, 0, 'Azuremyst Isle - Tattered Chest (2844) 3'),
(12095, @POOL + 2, 0, 'Azuremyst Isle - Tattered Chest (2844) 3'),
(@OGUID + 5, @POOL + 2, 0, 'Azuremyst Isle - Tattered Chest (2844) 3'),
(12097, @POOL + 3, 0, 'Azuremyst Isle - Tattered Chest (2844) 4'),
(@OGUID + 6, @POOL + 3, 0, 'Azuremyst Isle - Tattered Chest (2844) 4'),
(12098, @POOL + 3, 0, 'Azuremyst Isle - Tattered Chest (2844) 4');

-- Eversong Woods
SET @OGUID := 60642;
SET @POOL := 16498;

-- Missing spawns
DELETE FROM `gameobject` WHERE `id` IN (2845) AND `guid` BETWEEN @OGUID + 0 AND @OGUID + 25;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(@OGUID + 0, 2845, 530, 1, 1, 9348.390625, -7887.3994140625, 158.4431610107421875, -2.82742977142333984, 0, 0, -0.98768806457519531, 0.156436234712600708, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 1
(@OGUID + 1, 2845, 530, 1, 1, 9342.2568359375, -7898.17724609375, 142.246368408203125, 1.762782454490661621, 0, 0, 0.771624565124511718, 0.636078238487243652, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 1
(@OGUID + 2, 2845, 530, 1, 1, 9292.0048828125, -7974.42529296875, -37.7078971862792968, 0.436331570148468017, 0, 0, 0.216439247131347656, 0.976296067237854003, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 1
(@OGUID + 3, 2845, 530, 1, 1, 8342.580078125, -7951.3046875, 183.5680999755859375, 0.680676698684692382, 0, 0, 0.333806037902832031, 0.942641794681549072, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 2
(@OGUID + 4, 2845, 530, 1, 1, 8486.5302734375, -7989.3125, 156.599639892578125, 0.191985160112380981, 0, 0, 0.095845222473144531, 0.995396256446838378, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 2
(@OGUID + 5, 2845, 530, 1, 1, 8287.14453125, -7262.19970703125, 139.7483673095703125, 1.815141916275024414, 0, 0, 0.788010597229003906, 0.615661680698394775, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 3
(@OGUID + 6, 2845, 530, 1, 1, 8433.9404296875, -7555.21875, 161.53948974609375, 2.932138919830322265, 0, 0, 0.994521141052246093, 0.104535527527332305, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 3
(@OGUID + 7, 2845, 530, 1, 1, 8253.8916015625, -6693.859375, 86.01686859130859375, 2.356194972991943359, 0, 0, 0.923879623413085937, 0.382683247327804565, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 3
(@OGUID + 8, 2845, 530, 1, 1, 8545.6357421875, -7025.015625, 83.48480987548828125, 5.742135047912597656, 0, 0, -0.26723766326904296, 0.96363067626953125, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 4
(@OGUID + 9, 2845, 530, 1, 1, 8733.6015625, -7111.90625, 37.34553909301757812, 1.239183306694030761, 0, 0, 0.580702781677246093, 0.814115643501281738, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 4
(@OGUID + 10, 2845, 530, 1, 1, 8405.232421875, -7001.72998046875, 93.72124481201171875, 4.468043327331542968, 0, 0, -0.7880105972290039, 0.615661680698394775, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 4
(@OGUID + 11, 2845, 530, 1, 1, 8815.2236328125, -6988.04248046875, 33.64208602905273437, -2.75761318206787109, 0, 0, -0.98162651062011718, 0.190812408924102783, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 5
(@OGUID + 12, 2845, 530, 1, 1, 9167.796875, -6961.861328125, 6.301101207733154296, 0.907570242881774902, 0, 0, 0.438370704650878906, 0.898794233798980712, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 5
(@OGUID + 13, 2845, 530, 1, 1, 8805.4208984375, -5899.8759765625, 11.03487968444824218, 3.420850038528442382, 0, 0, -0.99026775360107421, 0.139175355434417724, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 6
(@OGUID + 14, 2845, 530, 1, 1, 8805.6533203125, -6096.244140625, 20.43907546997070312, 4.310965538024902343, 0, 0, -0.83388519287109375, 0.55193793773651123, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 6
(@OGUID + 15, 2845, 530, 1, 1, 8709.9775390625, -6027.74853515625, 7.889542102813720703, 4.48549652099609375, 0, 0, -0.7826080322265625, 0.622514784336090087, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 6
(@OGUID + 16, 2845, 530, 1, 1, 8940.3037109375, -5747.05224609375, 0.162974998354911804, 5.410521507263183593, 0, 0, -0.42261791229248046, 0.906307935714721679, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 7
(@OGUID + 17, 2845, 530, 1, 1, 9034.2119140625, -5864.50634765625, 0.089702002704143524, 0.698131442070007324, 0, 0, 0.342020034790039062, 0.939692676067352294, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 7
(@OGUID + 18, 2845, 530, 1, 1, 9090.8916015625, -5863.84619140625, 0.349002987146377563, 4.956737518310546875, 0, 0, -0.61566066741943359, 0.788011372089385986, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 7
(@OGUID + 19, 2845, 530, 1, 1, 8977.1787109375, -5736.40478515625, 0.367024004459381103, 4.293513298034667968, 0, 0, -0.8386697769165039, 0.544640243053436279, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 7
(@OGUID + 20, 2845, 530, 1, 1, 9110.3271484375, -5790.36962890625, 0.029617000371217727, 1.413715124130249023, 0, 0, 0.649447441101074218, 0.760406434535980224, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 7
(@OGUID + 21, 2845, 530, 1, 1, 8771.9091796875, -5683.58349609375, 0.120685003697872161, 3.124123096466064453, 0, 0, 0.99996185302734375, 0.008734640665352344, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 8
(@OGUID + 22, 2845, 530, 1, 1, 8782.2021484375, -5750.22265625, 0.406792014837265014, 2.059488296508789062, 0, 0, 0.857167243957519531, 0.515038192272186279, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 8
(@OGUID + 23, 2845, 530, 1, 1, 8878.2138671875, -5732.53857421875, 0.232910007238388061, 3.543023586273193359, 0, 0, -0.97992420196533203, 0.199370384216308593, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 8
(@OGUID + 24, 2845, 530, 1, 1, 8846.802734375, -5709.845703125, 0.462978005409240722, 1.239183306694030761, 0, 0, 0.580702781677246093, 0.814115643501281738, 600, 100, 1), -- Eversong Woods - Tattered Chest (2845) 8
(@OGUID + 25, 2845, 530, 1, 1, 8676.185546875, -5694.66162109375, 0.725703001022338867, 4.572763919830322265, 0, 0, -0.75470924377441406, 0.656059443950653076, 600, 100, 1); -- Eversong Woods - Tattered Chest (2845) 8

-- Existing spawns
UPDATE `gameobject` SET `spawntimesecs` = 600 WHERE `id` IN (2845) AND `guid` IN (12099, 12100, 12101, 12102, 12103, 12104, 12105, 12106, 12107, 12108, 33899, 33932, 33953);

DELETE FROM `pool_template` WHERE `entry` BETWEEN @POOL + 0 AND @POOL + 7;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(@POOL + 0, 1, 'Eversong Woods - Tattered Chest (2845) 1'),
(@POOL + 1, 1, 'Eversong Woods - Tattered Chest (2845) 2'),
(@POOL + 2, 1, 'Eversong Woods - Tattered Chest (2845) 3'),
(@POOL + 3, 1, 'Eversong Woods - Tattered Chest (2845) 4'),
(@POOL + 4, 1, 'Eversong Woods - Tattered Chest (2845) 5'),
(@POOL + 5, 1, 'Eversong Woods - Tattered Chest (2845) 6'),
(@POOL + 6, 1, 'Eversong Woods - Tattered Chest (2845) 7'),
(@POOL + 7, 1, 'Eversong Woods - Tattered Chest (2845) 8');

DELETE FROM `pool_gameobject` WHERE `guid` IN (12099, 12100, 12101, 12102, 12103, 12104, 12105, 12106, 12107, 12108, 33899, 33932, 33953) OR `guid` BETWEEN @OGUID + 0 AND @OGUID + 25;
INSERT INTO `pool_gameobject` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(@OGUID + 0, @POOL + 0, 0, 'Eversong Woods - Tattered Chest (2845) 1'),
(12102, @POOL + 0, 0, 'Eversong Woods - Tattered Chest (2845) 1'),
(@OGUID + 1, @POOL + 0, 0, 'Eversong Woods - Tattered Chest (2845) 1'),
(@OGUID + 2, @POOL + 0, 0, 'Eversong Woods - Tattered Chest (2845) 1'),
(12103, @POOL + 1, 0, 'Eversong Woods - Tattered Chest (2845) 2'),
(@OGUID + 3, @POOL + 1, 0, 'Eversong Woods - Tattered Chest (2845) 2'),
(@OGUID + 4, @POOL + 1, 0, 'Eversong Woods - Tattered Chest (2845) 2'),
(@OGUID + 5, @POOL + 2, 0, 'Eversong Woods - Tattered Chest (2845) 3'),
(12107, @POOL + 2, 0, 'Eversong Woods - Tattered Chest (2845) 3'),
(@OGUID + 6, @POOL + 2, 0, 'Eversong Woods - Tattered Chest (2845) 3'),
(@OGUID + 7, @POOL + 2, 0, 'Eversong Woods - Tattered Chest (2845) 3'),
(33899, @POOL + 3, 0, 'Eversong Woods - Tattered Chest (2845) 4'),
(@OGUID + 8, @POOL + 3, 0, 'Eversong Woods - Tattered Chest (2845) 4'),
(@OGUID + 9, @POOL + 3, 0, 'Eversong Woods - Tattered Chest (2845) 4'),
(@OGUID + 10, @POOL + 3, 0, 'Eversong Woods - Tattered Chest (2845) 4'),
(12108, @POOL + 3, 0, 'Eversong Woods - Tattered Chest (2845) 4'),
(@OGUID + 11, @POOL + 4, 0, 'Eversong Woods - Tattered Chest (2845) 5'),
(@OGUID + 12, @POOL + 4, 0, 'Eversong Woods - Tattered Chest (2845) 5'),
(33953, @POOL + 4, 0, 'Eversong Woods - Tattered Chest (2845) 5'),
(12104, @POOL + 4, 0, 'Eversong Woods - Tattered Chest (2845) 5'),
(@OGUID + 13, @POOL + 5, 0, 'Eversong Woods - Tattered Chest (2845) 6'),
(@OGUID + 14, @POOL + 5, 0, 'Eversong Woods - Tattered Chest (2845) 6'),
(12106, @POOL + 5, 0, 'Eversong Woods - Tattered Chest (2845) 6'),
(@OGUID + 15, @POOL + 5, 0, 'Eversong Woods - Tattered Chest (2845) 6'),
(12101, @POOL + 5, 0, 'Eversong Woods - Tattered Chest (2845) 6'),
(33932, @POOL + 5, 0, 'Eversong Woods - Tattered Chest (2845) 6'),
(@OGUID + 16, @POOL + 6, 0, 'Eversong Woods - Tattered Chest (2845) 7'),
(@OGUID + 17, @POOL + 6, 0, 'Eversong Woods - Tattered Chest (2845) 7'),
(@OGUID + 18, @POOL + 6, 0, 'Eversong Woods - Tattered Chest (2845) 7'),
(12100, @POOL + 6, 0, 'Eversong Woods - Tattered Chest (2845) 7'),
(@OGUID + 19, @POOL + 6, 0, 'Eversong Woods - Tattered Chest (2845) 7'),
(@OGUID + 20, @POOL + 6, 0, 'Eversong Woods - Tattered Chest (2845) 7'),
(12099, @POOL + 6, 0, 'Eversong Woods - Tattered Chest (2845) 7'),
(@OGUID + 21, @POOL + 7, 0, 'Eversong Woods - Tattered Chest (2845) 8'),
(@OGUID + 22, @POOL + 7, 0, 'Eversong Woods - Tattered Chest (2845) 8'),
(@OGUID + 23, @POOL + 7, 0, 'Eversong Woods - Tattered Chest (2845) 8'),
(12105, @POOL + 7, 0, 'Eversong Woods - Tattered Chest (2845) 8'),
(@OGUID + 24, @POOL + 7, 0, 'Eversong Woods - Tattered Chest (2845) 8'),
(@OGUID + 25, @POOL + 7, 0, 'Eversong Woods - Tattered Chest (2845) 8');

-- Bloodmyst Isle
SET @OGUID := 6209;
SET @POOL := 16506;

-- Missing spawns
DELETE FROM `gameobject` WHERE `id` IN (2846, 2849, 75293) AND `guid` BETWEEN @OGUID + 0 AND @OGUID + 34;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(@OGUID + 0, 2846, 530, 1, 1, -2315.081787109375, -11191.0302734375, 13.94209861755371093, 1.902408957481384277, 0, 0, 0.814115524291992187, 0.580702960491180419, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 1
(@OGUID + 1, 2846, 530, 1, 1, -2508.1875, -11249.017578125, 36.19548416137695312, 5.550147056579589843, 0, 0, -0.358367919921875, 0.933580458164215087, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 1
(@OGUID + 2, 2846, 530, 1, 1, -2514.785888671875, -11127.396484375, 16.80916213989257812, 3.961898565292358398, 0, 0, -0.91705989837646484, 0.398749500513076782, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 1
(@OGUID + 3, 2846, 530, 1, 1, -2422.167236328125, -11318.396484375, 29.50377082824707031, 5.84685373306274414, 0, 0, -0.21643924713134765, 0.976296067237854003, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 1
(@OGUID + 4, 2846, 530, 1, 1, -2415.964111328125, -11222.4111328125, 24.28668212890625, 2.72271275520324707, 0, 0, 0.978147506713867187, 0.207912087440490722, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 1
(@OGUID + 5, 2846, 530, 1, 1, -2816.641845703125, -11219.6904296875, 2.085382938385009765, 1.32644820213317871, 0, 0, 0.615660667419433593, 0.788011372089385986, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 2
(@OGUID + 6, 2846, 530, 1, 1, -2820.947509765625, -11420.7392578125, 5.266423225402832031, 3.892086982727050781, 0, 0, -0.93041706085205078, 0.366502493619918823, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 2
(@OGUID + 7, 2846, 530, 1, 1, -2816.791748046875, -11521.4580078125, 3.551013946533203125, 6.09120035171508789, 0, 0, -0.09584522247314453, 0.995396256446838378, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 2
(@OGUID + 8, 2846, 530, 1, 1, -2257.208251953125, -12322.2861328125, 57.29496383666992187, 2.565631866455078125, 0, 0, 0.958819389343261718, 0.284016460180282592, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 3
(@OGUID + 9, 2846, 530, 1, 1, -2441.07373046875, -11773.0068359375, 14.12316417694091796, 5.375615119934082031, 0, 0, -0.4383707046508789, 0.898794233798980712, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 3
(@OGUID + 10, 2846, 530, 1, 1, -2532.938232421875, -11961.8232421875, 20.45257759094238281, 0, 0, 0, 0, 1, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 3
(@OGUID + 11, 2846, 530, 1, 1, -2395.802001953125, -12166.826171875, 32.98817825317382812, 5.270895957946777343, 0, 0, -0.48480892181396484, 0.87462007999420166, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 3
(@OGUID + 12, 2846, 530, 1, 1, -2513.0068359375, -12197.3330078125, 27.98298072814941406, 1.762782454490661621, 0, 0, 0.771624565124511718, 0.636078238487243652, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 3
(@OGUID + 13, 2846, 530, 1, 1, -1796.316162109375, -12065.8564453125, 31.659881591796875, 1.972219824790954589, 0, 0, 0.83388519287109375, 0.55193793773651123, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 4
(@OGUID + 14, 2846, 530, 1, 1, -1136.5537109375, -11840.462890625, -1.63031005859375, 2.164205789566040039, 0, 0, 0.882946968078613281, 0.469472706317901611, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 4
(@OGUID + 15, 2846, 530, 1, 1, -1845.208984375, -12093.4248046875, 33.01601409912109375, 1.012289404869079589, 0, 0, 0.484808921813964843, 0.87462007999420166, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 4
(@OGUID + 16, 2846, 530, 1, 1, -1713.0931396484375, -11621.1533203125, 34.2453765869140625, 4.363324165344238281, 0, 0, -0.81915187835693359, 0.573576688766479492, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 5
(@OGUID + 17, 2846, 530, 1, 1, -1814.4840087890625, -11553.1123046875, 34.16876983642578125, 4.1538848876953125, 0, 0, -0.8746194839477539, 0.484810054302215576, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 5
(@OGUID + 18, 2846, 530, 1, 1, -1806.03857421875, -11684.298828125, 33.98169326782226562, 3.926995515823364257, 0, 0, -0.92387866973876953, 0.38268551230430603, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 5
(@OGUID + 19, 2846, 530, 1, 1, -1681.670166015625, -11801.6201171875, 22.05923652648925781, 4.712389945983886718, 0, 0, -0.70710659027099609, 0.707106947898864746, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 6
(@OGUID + 20, 2846, 530, 1, 1, -1453.5301513671875, -11844.0322265625, 19.05023574829101562, 3.036838293075561523, 0, 0, 0.998628616333007812, 0.052353221923112869, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 6
(@OGUID + 21, 2846, 530, 1, 1, -1523.1407470703125, -11818.052734375, 23.21690177917480468, 0.27925160527229309, 0, 0, 0.139172554016113281, 0.990268170833587646, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 6
(@OGUID + 22, 2846, 530, 1, 1, -1622.558349609375, -11917.3193359375, 9.328012466430664062, 4.45059061050415039, 0, 0, -0.79335308074951171, 0.608761727809906005, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 6
(@OGUID + 23, 2846, 530, 1, 1, -1517.6060791015625, -12025.7939453125, 10.71734142303466796, 4.276057243347167968, 0, 0, -0.84339141845703125, 0.537299633026123046, 600, 100, 1), -- Bloodmyst Isle - Tattered Chest (2846) 6
(@OGUID + 24, 2849, 530, 1, 1, -1134.3094482421875, -11093.9443359375, -76.1350936889648437, 4.572763919830322265, 0, 0, -0.75470924377441406, 0.656059443950653076, 600, 100, 1), -- Bloodmyst Isle - Battered Chest (2849) 1
(@OGUID + 25, 2849, 530, 1, 1, -1089.0440673828125, -11248.623046875, -44.3950653076171875, 1.692969322204589843, 0, 0, 0.748955726623535156, 0.662620067596435546, 600, 100, 1), -- Bloodmyst Isle - Battered Chest (2849) 1
(@OGUID + 26, 2849, 530, 1, 1, -1556.9947509765625, -11025.0830078125, 48.13332748413085937, 5.619962215423583984, 0, 0, -0.32556724548339843, 0.945518851280212402, 600, 100, 1), -- Bloodmyst Isle - Battered Chest (2849) 2
(@OGUID + 27, 2849, 530, 1, 1, -1540.30810546875, -11347.3720703125, 67.9313812255859375, 0.471238493919372558, 0, 0, 0.233445167541503906, 0.972369968891143798, 600, 100, 1), -- Bloodmyst Isle - Battered Chest (2849) 2
(@OGUID + 28, 2849, 530, 1, 1, -2073.28759765625, -10768.701171875, 70.6554718017578125, 4.468043327331542968, 0, 0, -0.7880105972290039, 0.615661680698394775, 600, 100, 1), -- Bloodmyst Isle - Battered Chest (2849) 3
(@OGUID + 29, 2849, 530, 1, 1, -1846.6885986328125, -10862.2998046875, 66.69970703125, 0.034906249493360519, 0, 0, 0.017452239990234375, 0.999847710132598876, 600, 100, 1), -- Bloodmyst Isle - Battered Chest (2849) 3
(@OGUID + 30, 2849, 530, 1, 1, -2014.0845947265625, -10853.029296875, 62.1449737548828125, 1.099556446075439453, 0, 0, 0.522498130798339843, 0.852640450000762939, 600, 100, 1), -- Bloodmyst Isle - Battered Chest (2849) 3
(@OGUID + 31, 75293, 530, 1, 1, -1878.1353759765625, -10533.8193359375, 176.96588134765625, 0.069811686873435974, 0, 0, 0.034898757934570312, 0.999390840530395507, 600, 100, 1), -- Bloodmyst Isle - Large Battered Chest (75293)
(@OGUID + 32, 75293, 530, 1, 1, -1831.931396484375, -10636.306640625, 147.647186279296875, 5.462882041931152343, 0, 0, -0.39874839782714843, 0.917060375213623046, 600, 100, 1), -- Bloodmyst Isle - Large Battered Chest (75293)
(@OGUID + 33, 75293, 530, 1, 1, -2057.12158203125, -10624.9951171875, 147.67193603515625, 4.502951622009277343, 0, 0, -0.7771453857421875, 0.629321098327636718, 600, 100, 1), -- Bloodmyst Isle - Large Battered Chest (75293)
(@OGUID + 34, 75293, 530, 1, 1, -1910.2332763671875, -10731.37890625, 112.429840087890625, 1.396261811256408691, 0, 0, 0.642786979675292968, 0.766044974327087402, 600, 100, 1); -- Bloodmyst Isle - Large Battered Chest (75293)

DELETE FROM `pool_template` WHERE `entry` BETWEEN @POOL + 0 AND @POOL + 9;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(@POOL + 0, 1, 'Bloodmyst Isle - Tattered Chest (2846) 1'),
(@POOL + 1, 1, 'Bloodmyst Isle - Tattered Chest (2846) 2'),
(@POOL + 2, 1, 'Bloodmyst Isle - Tattered Chest (2846) 3'),
(@POOL + 3, 1, 'Bloodmyst Isle - Tattered Chest (2846) 4'),
(@POOL + 4, 1, 'Bloodmyst Isle - Tattered Chest (2846) 5'),
(@POOL + 5, 1, 'Bloodmyst Isle - Tattered Chest (2846) 6'),
(@POOL + 6, 1, 'Bloodmyst Isle - Battered Chest (2849) 1'),
(@POOL + 7, 1, 'Bloodmyst Isle - Battered Chest (2849) 2'),
(@POOL + 8, 1, 'Bloodmyst Isle - Battered Chest (2849) 3'),
(@POOL + 9, 1, 'Bloodmyst Isle - Large Battered Chest (75293)');

DELETE FROM `pool_gameobject` WHERE `guid` BETWEEN @OGUID + 0 AND @OGUID + 34;
INSERT INTO `pool_gameobject` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(@OGUID + 0, @POOL + 0, 0, 'Bloodmyst Isle - Tattered Chest (2846) 1'),
(@OGUID + 1, @POOL + 0, 0, 'Bloodmyst Isle - Tattered Chest (2846) 1'),
(@OGUID + 2, @POOL + 0, 0, 'Bloodmyst Isle - Tattered Chest (2846) 1'),
(@OGUID + 3, @POOL + 0, 0, 'Bloodmyst Isle - Tattered Chest (2846) 1'),
(@OGUID + 4, @POOL + 0, 0, 'Bloodmyst Isle - Tattered Chest (2846) 1'),
(@OGUID + 5, @POOL + 1, 0, 'Bloodmyst Isle - Tattered Chest (2846) 2'),
(@OGUID + 6, @POOL + 1, 0, 'Bloodmyst Isle - Tattered Chest (2846) 2'),
(@OGUID + 7, @POOL + 1, 0, 'Bloodmyst Isle - Tattered Chest (2846) 2'),
(@OGUID + 8, @POOL + 2, 0, 'Bloodmyst Isle - Tattered Chest (2846) 3'),
(@OGUID + 9, @POOL + 2, 0, 'Bloodmyst Isle - Tattered Chest (2846) 3'),
(@OGUID + 10, @POOL + 2, 0, 'Bloodmyst Isle - Tattered Chest (2846) 3'),
(@OGUID + 11, @POOL + 2, 0, 'Bloodmyst Isle - Tattered Chest (2846) 3'),
(@OGUID + 12, @POOL + 2, 0, 'Bloodmyst Isle - Tattered Chest (2846) 3'),
(@OGUID + 13, @POOL + 3, 0, 'Bloodmyst Isle - Tattered Chest (2846) 4'),
(@OGUID + 14, @POOL + 3, 0, 'Bloodmyst Isle - Tattered Chest (2846) 4'),
(@OGUID + 15, @POOL + 3, 0, 'Bloodmyst Isle - Tattered Chest (2846) 4'),
(@OGUID + 16, @POOL + 4, 0, 'Bloodmyst Isle - Tattered Chest (2846) 5'),
(@OGUID + 17, @POOL + 4, 0, 'Bloodmyst Isle - Tattered Chest (2846) 5'),
(@OGUID + 18, @POOL + 4, 0, 'Bloodmyst Isle - Tattered Chest (2846) 5'),
(@OGUID + 19, @POOL + 5, 0, 'Bloodmyst Isle - Tattered Chest (2846) 6'),
(@OGUID + 20, @POOL + 5, 0, 'Bloodmyst Isle - Tattered Chest (2846) 6'),
(@OGUID + 21, @POOL + 5, 0, 'Bloodmyst Isle - Tattered Chest (2846) 6'),
(@OGUID + 22, @POOL + 5, 0, 'Bloodmyst Isle - Tattered Chest (2846) 6'),
(@OGUID + 23, @POOL + 5, 0, 'Bloodmyst Isle - Tattered Chest (2846) 6'),
(@OGUID + 24, @POOL + 6, 0, 'Bloodmyst Isle - Battered Chest (2849) 1'),
(@OGUID + 25, @POOL + 6, 0, 'Bloodmyst Isle - Battered Chest (2849) 1'),
(@OGUID + 26, @POOL + 7, 0, 'Bloodmyst Isle - Battered Chest (2849) 2'),
(@OGUID + 27, @POOL + 7, 0, 'Bloodmyst Isle - Battered Chest (2849) 2'),
(@OGUID + 28, @POOL + 8, 0, 'Bloodmyst Isle - Battered Chest (2849) 3'),
(@OGUID + 29, @POOL + 8, 0, 'Bloodmyst Isle - Battered Chest (2849) 3'),
(@OGUID + 30, @POOL + 8, 0, 'Bloodmyst Isle - Battered Chest (2849) 3'),
(@OGUID + 31, @POOL + 9, 0, 'Bloodmyst Isle - Large Battered Chest (75293)'),
(@OGUID + 32, @POOL + 9, 0, 'Bloodmyst Isle - Large Battered Chest (75293)'),
(@OGUID + 33, @POOL + 9, 0, 'Bloodmyst Isle - Large Battered Chest (75293)'),
(@OGUID + 34, @POOL + 9, 0, 'Bloodmyst Isle - Large Battered Chest (75293)');

-- Loot of Tattered Chest (2846), it only had a Recruit's Shirt
DELETE FROM `gameobject_loot_template` WHERE `Entry` = 2278;
INSERT INTO `gameobject_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(2278, 118, 0, 0, 0, 1, 1, 2, 3, 'Tattered Chest - Minor Healing Potion'),
(2278, 858, 0, 0, 0, 1, 1, 1, 2, 'Tattered Chest - Lesser Healing Potion'),
(2278, 2455, 0, 0, 0, 1, 1, 1, 2, 'Tattered Chest - Minor Mana Potion'),
(2278, 414, 0, 0, 0, 1, 2, 1, 1, 'Tattered Chest - Dalaran Sharp'),
(2278, 1179, 0, 0, 0, 1, 2, 1, 1, 'Tattered Chest - Ice Cold Milk'),
(2278, 2287, 0, 0, 0, 1, 2, 1, 1, 'Tattered Chest - Haunch of Meat'),
(2278, 4537, 0, 0, 0, 1, 2, 1, 1, 'Tattered Chest - Tel''Abim Banana'),
(2278, 4541, 0, 0, 0, 1, 2, 1, 1, 'Tattered Chest - Freshly Baked Bread'),
(2278, 4605, 0, 0, 0, 1, 2, 1, 1, 'Tattered Chest - Red-speckled Mushroom'),
(2278, 765, 0, 0, 0, 1, 3, 1, 1, 'Tattered Chest - Silverleaf'),
(2278, 783, 0, 0, 0, 1, 3, 1, 1, 'Tattered Chest - Light Hide'),
(2278, 785, 0, 0, 0, 1, 3, 1, 2, 'Tattered Chest - Mageroyal'),
(2278, 2318, 0, 0, 0, 1, 3, 2, 3, 'Tattered Chest - Light Leather'),
(2278, 2447, 0, 0, 0, 1, 3, 2, 4, 'Tattered Chest - Peacebloom'),
(2278, 2449, 0, 0, 0, 1, 3, 2, 3, 'Tattered Chest - Earthroot'),
(2278, 2450, 0, 0, 0, 1, 3, 1, 2, 'Tattered Chest - Briarthorn'),
(2278, 2589, 0, 0, 0, 1, 3, 1, 3, 'Tattered Chest - Linen Cloth'),
(2278, 2770, 0, 0, 0, 1, 3, 2, 3, 'Tattered Chest - Copper Ore'),
(2278, 2835, 0, 0, 0, 1, 3, 2, 3, 'Tattered Chest - Rough Stone'),
(2278, 2996, 0, 0, 0, 1, 3, 1, 1, 'Tattered Chest - Bolt of Linen Cloth'),
(2278, 774, 0, 9, 0, 1, 4, 1, 1, 'Tattered Chest - Malachite'),
(2278, 818, 0, 9, 0, 1, 4, 1, 1, 'Tattered Chest - Tigerseye'),
(2278, 1206, 0, 5, 0, 1, 4, 1, 1, 'Tattered Chest - Moss Agate'),
(2278, 1210, 0, 6, 0, 1, 4, 1, 1, 'Tattered Chest - Shadowgem'),
(2278, 2842, 0, 3, 0, 1, 4, 1, 2, 'Tattered Chest - Silver Bar'),
(2278, 3577, 0, 2, 0, 1, 4, 1, 1, 'Tattered Chest - Gold Bar'),
(2278, 38, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Recruit''s Shirt'),
(2278, 1495, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Calico Shoes'),
(2278, 1497, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Calico Cloak'),
(2278, 1498, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Calico Gloves'),
(2278, 1499, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Calico Pants'),
(2278, 1501, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Calico Tunic'),
(2278, 1502, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Warped Leather Belt'),
(2278, 1503, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Warped Leather Boots'),
(2278, 1504, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Warped Leather Bracers'),
(2278, 1506, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Warped Leather Gloves'),
(2278, 1507, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Warped Leather Pants'),
(2278, 1509, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Warped Leather Vest'),
(2278, 1510, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Heavy Hammer'),
(2278, 1511, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Commoner''s Sword'),
(2278, 1512, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Crude Battle Axe'),
(2278, 1513, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Old Greatsword'),
(2278, 1514, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Rusty Warhammer'),
(2278, 1515, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Rough Wooden Staff'),
(2278, 1516, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Worn Hatchet'),
(2278, 1730, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Worn Mail Belt'),
(2278, 1731, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Worn Mail Boots'),
(2278, 1732, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Worn Mail Bracers'),
(2278, 1734, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Worn Mail Gloves'),
(2278, 1735, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Worn Mail Pants'),
(2278, 1737, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Worn Mail Vest'),
(2278, 2073, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Dwarven Hatchet'),
(2278, 2214, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Wooden Buckler'),
(2278, 2215, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Wooden Shield'),
(2278, 2408, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Pattern: Fine Leather Gloves'),
(2278, 2555, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Recipe: Swiftness Potion'),
(2278, 2598, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Pattern: Red Linen Robe'),
(2278, 2632, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Curved Dagger'),
(2278, 2657, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Red Leather Bag'),
(2278, 2763, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Fisherman Knife'),
(2278, 2777, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Feeble Shortbow'),
(2278, 2778, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Cheap Blunderbuss'),
(2278, 2961, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Burnt Leather Vest'),
(2278, 2971, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Spellbinder Boots'),
(2278, 3207, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Hunting Bracers'),
(2278, 3213, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Veteran Bracers'),
(2278, 3374, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Calico Belt'),
(2278, 3375, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Calico Bracers'),
(2278, 3651, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Veteran Shield'),
(2278, 4408, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Schematic: Mechanical Squirrel Box'),
(2278, 4561, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Scalping Tomahawk'),
(2278, 4566, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Sturdy Quarterstaff'),
(2278, 4569, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Staunch Hammer'),
(2278, 4570, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Birchwood Maul'),
(2278, 4577, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Compact Shotgun'),
(2278, 4689, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Hunting Cloak'),
(2278, 5069, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Fire Wand'),
(2278, 5071, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Shadow Wand'),
(2278, 5573, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Green Leather Bag'),
(2278, 6267, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Disciple''s Pants'),
(2278, 6268, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Pioneer Tunic'),
(2278, 6269, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Pioneer Trousers'),
(2278, 6271, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Pattern: Red Linen Vest'),
(2278, 6336, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Infantry Tunic'),
(2278, 6337, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Infantry Leggings'),
(2278, 6510, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Infantry Gauntlets'),
(2278, 6537, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Willow Boots'),
(2278, 6542, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Willow Cape'),
(2278, 6543, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Willow Bracers'),
(2278, 8180, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Hunting Bow'),
(2278, 9742, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Simple Cord'),
(2278, 9747, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Simple Britches'),
(2278, 9751, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Gypsy Sandals'),
(2278, 9755, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Gypsy Gloves'),
(2278, 9759, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Cadet Boots'),
(2278, 9761, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Cadet Cloak'),
(2278, 9762, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Cadet Gauntlets'),
(2278, 15933, 0, 0, 0, 1, 5, 1, 1, 'Tattered Chest - Simple Branch');

-- Ghostlands
SET @OGUID := 4315;
SET @POOL := 16516;

-- Missing spawns
DELETE FROM `gameobject` WHERE `id` IN (2849, 75293, 106319, 111095) AND `guid` BETWEEN @OGUID + 0 AND @OGUID + 27;
INSERT INTO `gameobject` (`guid`, `id`, `map`, `spawnMask`, `phaseMask`, `position_x`, `position_y`, `position_z`, `orientation`, `rotation0`, `rotation1`, `rotation2`, `rotation3`, `spawntimesecs`, `animprogress`, `state`) VALUES
(@OGUID + 0, 111095, 530, 1, 1, 7164.01806640625, -6603.73291015625, 60.50824737548828125, 5.323255538940429687, 0, 0, -0.46174812316894531, 0.887011110782623291, 600, 100, 1), -- Ghostlands - Tattered Chest (111095)
(@OGUID + 1, 111095, 530, 1, 1, 6783.197265625, -7199.501953125, 25.77179527282714843, 0.837757468223571777, 0, 0, 0.406736373901367187, 0.913545548915863037, 600, 100, 1), -- Ghostlands - Tattered Chest (111095)
(@OGUID + 2, 106319, 530, 1, 1, 7825.447265625, -7838.88037109375, 169.6896820068359375, 0.15707901120185852, 0, 0, 0.078458786010742187, 0.996917366981506347, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 1
(@OGUID + 3, 106319, 530, 1, 1, 7828.2880859375, -7910.99462890625, 294.16424560546875, 0.017452461645007133, 0, 0, 0.008726119995117187, 0.999961912631988525, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 1
(@OGUID + 4, 106319, 530, 1, 1, 8052.19091796875, -7849.67724609375, 180.5173797607421875, 3.141592741012573242, 0, 0, -1, 0, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 1
(@OGUID + 5, 106319, 530, 1, 1, 7651.68212890625, -7144.56396484375, 153.5474395751953125, 5.340708732604980468, 0, 0, -0.45398998260498046, 0.891006767749786376, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 2
(@OGUID + 6, 106319, 530, 1, 1, 7593.18603515625, -7280.60595703125, 155.0066375732421875, 3.473210096359252929, 0, 0, -0.98628520965576171, 0.165049895644187927, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 2
(@OGUID + 7, 106319, 530, 1, 1, 7626.720703125, -7477.81494140625, 161.88909912109375, 6.14356088638305664, 0, 0, -0.06975555419921875, 0.997564136981964111, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 2
(@OGUID + 8, 106319, 530, 1, 1, 7943.26904296875, -6716.94677734375, 35.34872817993164062, -2.74016189575195312, 0, 0, -0.97992420196533203, 0.199370384216308593, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 3
(@OGUID + 9, 106319, 530, 1, 1, 7966.60693359375, -6557.32861328125, 57.7398681640625, 2.164205789566040039, 0, 0, 0.882946968078613281, 0.469472706317901611, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 3
(@OGUID + 10, 106319, 530, 1, 1, 7917.97314453125, -6254.814453125, 39.78503036499023437, 1.204277276992797851, 0, 0, 0.56640625, 0.824126183986663818, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 4
(@OGUID + 11, 106319, 530, 1, 1, 7988.2568359375, -6098.12744140625, 20.41779518127441406, 0.733038187026977539, 0, 0, 0.358367919921875, 0.933580458164215087, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 4
(@OGUID + 12, 106319, 530, 1, 1, 7151.56103515625, -6244.48974609375, 21.80349540710449218, 0.785396754741668701, 0, 0, 0.38268280029296875, 0.923879802227020263, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 5
(@OGUID + 13, 106319, 530, 1, 1, 7138.8984375, -6196.390625, 21.56857109069824218, 0.942476630210876464, 0, 0, 0.453989982604980468, 0.891006767749786376, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 5
(@OGUID + 14, 106319, 530, 1, 1, 7344.84814453125, -5957.92431640625, 15.93715286254882812, 6.03883981704711914, 0, 0, -0.12186908721923828, 0.9925462007522583, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 6
(@OGUID + 15, 106319, 530, 1, 1, 7194.93896484375, -5962.3603515625, 21.32486915588378906, 2.67034769058227539, 0, 0, 0.972369194030761718, 0.233448356389999389, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 6
(@OGUID + 16, 106319, 530, 1, 1, 7181.9384765625, -5858.966796875, 14.44211483001708984, 3.106652259826660156, 0, 0, 0.999847412109375, 0.017469281330704689, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 6
(@OGUID + 17, 106319, 530, 1, 1, 7019.9306640625, -5693.78759765625, 82.67047882080078125, 2.251473426818847656, 0, 0, 0.902585029602050781, 0.430511653423309326, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 7
(@OGUID + 18, 106319, 530, 1, 1, 7050.58251953125, -5736.326171875, 84.08641815185546875, 0.383971005678176879, 0, 0, 0.190808296203613281, 0.981627285480499267, 600, 100, 1), -- Ghostlands - Battered Chest (106319) 7
(@OGUID + 19, 2849, 530, 1, 1, 7351.85400390625, -7824.33251953125, 147.920196533203125, 1.082102894783020019, 0, 0, 0.51503753662109375, 0.857167601585388183, 600, 100, 1), -- Ghostlands - Battered Chest (2849) 1
(@OGUID + 20, 2849, 530, 1, 1, 7271.18701171875, -7755.77001953125, 150.018524169921875, 4.956737518310546875, 0, 0, -0.61566066741943359, 0.788011372089385986, 600, 100, 1), -- Ghostlands - Battered Chest (2849) 1
(@OGUID + 21, 2849, 530, 1, 1, 7473.455078125, -7896.78662109375, 160.006317138671875, 2.129300594329833984, 0, 0, 0.874619483947753906, 0.484810054302215576, 600, 100, 1), -- Ghostlands - Battered Chest (2849) 1
(@OGUID + 22, 2849, 530, 1, 1, 6806.115234375, -7428.17529296875, 47.94741439819335937, 1.797688722610473632, 0, 0, 0.7826080322265625, 0.622514784336090087, 600, 100, 1), -- Ghostlands - Battered Chest (2849) 2
(@OGUID + 23, 2849, 530, 1, 1, 7153.0546875, -7575.98681640625, 49.18671798706054687, 2.042035102844238281, 0, 0, 0.852640151977539062, 0.522498607635498046, 600, 100, 1), -- Ghostlands - Battered Chest (2849) 2
(@OGUID + 24, 2849, 530, 1, 1, 6660.6044921875, -7406.60400390625, 57.55510330200195312, 2.024578809738159179, 0, 0, 0.848047256469726562, 0.529920578002929687, 600, 100, 1), -- Ghostlands - Battered Chest (2849) 2
(@OGUID + 25, 2849, 530, 1, 1, 7007.033203125, -7526.05908203125, 48.84354400634765625, 2.72271275520324707, 0, 0, 0.978147506713867187, 0.207912087440490722, 600, 100, 1), -- Ghostlands - Battered Chest (2849) 2
(@OGUID + 26, 75293, 530, 1, 1, 6527.4453125, -6514.33349609375, 43.76202011108398437, 3.473210096359252929, 0, 0, -0.98628520965576171, 0.165049895644187927, 600, 100, 1), -- Ghostlands - Large Battered Chest (75293)
(@OGUID + 27, 75293, 530, 1, 1, 6645.44921875, -6329.88427734375, 9.133299827575683593, 2.949595451354980468, 0, 0, 0.995395660400390625, 0.095851235091686248, 600, 100, 1); -- Ghostlands - Large Battered Chest (75293)

-- Existing spawns
UPDATE `gameobject` SET `spawntimesecs` = 600 WHERE `id` IN (2849, 75293, 106319, 111095) AND `guid` IN (27287, 27337, 27378, 27422, 27446, 27493, 27515, 27522, 27542, 33980, 34000, 34002);

DELETE FROM `pool_template` WHERE `entry` BETWEEN @POOL + 0 AND @POOL + 10;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(@POOL + 0, 1, 'Ghostlands - Tattered Chest (111095)'),
(@POOL + 1, 1, 'Ghostlands - Battered Chest (106319) 1'),
(@POOL + 2, 1, 'Ghostlands - Battered Chest (106319) 2'),
(@POOL + 3, 1, 'Ghostlands - Battered Chest (106319) 3'),
(@POOL + 4, 1, 'Ghostlands - Battered Chest (106319) 4'),
(@POOL + 5, 1, 'Ghostlands - Battered Chest (106319) 5'),
(@POOL + 6, 1, 'Ghostlands - Battered Chest (106319) 6'),
(@POOL + 7, 1, 'Ghostlands - Battered Chest (106319) 7'),
(@POOL + 8, 1, 'Ghostlands - Battered Chest (2849) 1'),
(@POOL + 9, 1, 'Ghostlands - Battered Chest (2849) 2'),
(@POOL + 10, 1, 'Ghostlands - Large Battered Chest (75293)');

DELETE FROM `pool_gameobject` WHERE `guid` IN (27287, 27337, 27378, 27422, 27446, 27493, 27515, 27522, 27542, 33980, 34000, 34002) OR `guid` BETWEEN @OGUID + 0 AND @OGUID + 27;
INSERT INTO `pool_gameobject` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(@OGUID + 0, @POOL + 0, 0, 'Ghostlands - Tattered Chest (111095)'),
(@OGUID + 1, @POOL + 0, 0, 'Ghostlands - Tattered Chest (111095)'),
(27522, @POOL + 0, 0, 'Ghostlands - Tattered Chest (111095)'),
(@OGUID + 2, @POOL + 1, 0, 'Ghostlands - Battered Chest (106319) 1'),
(@OGUID + 3, @POOL + 1, 0, 'Ghostlands - Battered Chest (106319) 1'),
(@OGUID + 4, @POOL + 1, 0, 'Ghostlands - Battered Chest (106319) 1'),
(@OGUID + 5, @POOL + 2, 0, 'Ghostlands - Battered Chest (106319) 2'),
(@OGUID + 6, @POOL + 2, 0, 'Ghostlands - Battered Chest (106319) 2'),
(@OGUID + 7, @POOL + 2, 0, 'Ghostlands - Battered Chest (106319) 2'),
(27337, @POOL + 2, 0, 'Ghostlands - Battered Chest (106319) 2'),
(@OGUID + 8, @POOL + 3, 0, 'Ghostlands - Battered Chest (106319) 3'),
(@OGUID + 9, @POOL + 3, 0, 'Ghostlands - Battered Chest (106319) 3'),
(27378, @POOL + 3, 0, 'Ghostlands - Battered Chest (106319) 3'),
(@OGUID + 10, @POOL + 4, 0, 'Ghostlands - Battered Chest (106319) 4'),
(27422, @POOL + 4, 0, 'Ghostlands - Battered Chest (106319) 4'),
(@OGUID + 11, @POOL + 4, 0, 'Ghostlands - Battered Chest (106319) 4'),
(34002, @POOL + 4, 0, 'Ghostlands - Battered Chest (106319) 4'),
(33980, @POOL + 5, 0, 'Ghostlands - Battered Chest (106319) 5'),
(27515, @POOL + 5, 0, 'Ghostlands - Battered Chest (106319) 5'),
(@OGUID + 12, @POOL + 5, 0, 'Ghostlands - Battered Chest (106319) 5'),
(@OGUID + 13, @POOL + 5, 0, 'Ghostlands - Battered Chest (106319) 5'),
(34000, @POOL + 5, 0, 'Ghostlands - Battered Chest (106319) 5'),
(27446, @POOL + 6, 0, 'Ghostlands - Battered Chest (106319) 6'),
(@OGUID + 14, @POOL + 6, 0, 'Ghostlands - Battered Chest (106319) 6'),
(@OGUID + 15, @POOL + 6, 0, 'Ghostlands - Battered Chest (106319) 6'),
(@OGUID + 16, @POOL + 6, 0, 'Ghostlands - Battered Chest (106319) 6'),
(@OGUID + 17, @POOL + 7, 0, 'Ghostlands - Battered Chest (106319) 7'),
(27493, @POOL + 7, 0, 'Ghostlands - Battered Chest (106319) 7'),
(@OGUID + 18, @POOL + 7, 0, 'Ghostlands - Battered Chest (106319) 7'),
(@OGUID + 19, @POOL + 8, 0, 'Ghostlands - Battered Chest (2849) 1'),
(27287, @POOL + 8, 0, 'Ghostlands - Battered Chest (2849) 1'),
(@OGUID + 20, @POOL + 8, 0, 'Ghostlands - Battered Chest (2849) 1'),
(@OGUID + 21, @POOL + 8, 0, 'Ghostlands - Battered Chest (2849) 1'),
(@OGUID + 22, @POOL + 9, 0, 'Ghostlands - Battered Chest (2849) 2'),
(@OGUID + 23, @POOL + 9, 0, 'Ghostlands - Battered Chest (2849) 2'),
(@OGUID + 24, @POOL + 9, 0, 'Ghostlands - Battered Chest (2849) 2'),
(@OGUID + 25, @POOL + 9, 0, 'Ghostlands - Battered Chest (2849) 2'),
(@OGUID + 26, @POOL + 10, 0, 'Ghostlands - Large Battered Chest (75293)'),
(27542, @POOL + 10, 0, 'Ghostlands - Large Battered Chest (75293)'),
(@OGUID + 27, @POOL + 10, 0, 'Ghostlands - Large Battered Chest (75293)');
