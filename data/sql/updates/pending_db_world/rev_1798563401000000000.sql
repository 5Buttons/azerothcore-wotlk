-- Fix MovementType on Eastern Kingdoms spawns whose waypoint_data path already exists in AC
-- or whose MovementType = 2 has no valid waypoint path
-- Wetlands: Thomas Booker (1437, guid 9468) already has 7-node path 94680 and leads a 2-NPC formation
UPDATE `creature` SET `MovementType` = 2 WHERE `guid` = 9468 AND `id` = 1437;
-- Arathi Highlands: Gor'mul (2792, guid 11222) already has 6-node path 112220
UPDATE `creature` SET `MovementType` = 2 WHERE `guid` = 11222 AND `id` = 2792;
-- The Hinterlands: Razorbeak Skylord (2659, guid 93615) already has 41-node path 936150
UPDATE `creature` SET `wander_distance` = 0, `MovementType` = 2 WHERE `guid` = 93615 AND `id` = 2659;
-- Eastern Plaguelands: Gish the Unmoving (10825, guid 86626) has MovementType = 2 with path_id = 0
UPDATE `creature` SET `MovementType` = 0 WHERE `guid` = 86626 AND `id` = 10825;
-- Dun Morogh / Ironforge (AQ War Effort, event 22): fix 6 spawns with MovementType = 2 and path_id = 0
UPDATE `creature` SET `wander_distance` = 4, `MovementType` = 1 WHERE `guid` IN (83135, 83136, 83137, 83138) AND `id` = 15663;
UPDATE `creature` SET `MovementType` = 0 WHERE `guid` = 83139 AND `id` = 15663;
UPDATE `creature` SET `MovementType` = 0 WHERE `guid` = 83140 AND `id` = 15701;
