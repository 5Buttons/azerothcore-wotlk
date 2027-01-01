-- Spawn groups can hold a minimum of living creatures
ALTER TABLE `spawn_group_template`
  ADD COLUMN `minAlive` int unsigned NOT NULL DEFAULT 0 COMMENT 'A death that leaves fewer living creatures respawns random dead members at once, 0 = never' AFTER `groupFlags`,
  ADD COLUMN `refillTo` int unsigned NOT NULL DEFAULT 0 COMMENT 'Living creatures after such a refill, at least minAlive' AFTER `minAlive`;

-- Drakkari Skullcrusher (quest 12690 Fuel for the Fire): below 15 alive, refilled to 20 (sniffs, builds 71317 and 71586)
DELETE FROM `spawn_group_template` WHERE `groupId` = 107;
INSERT INTO `spawn_group_template` (`groupId`, `groupName`, `groupFlags`, `minAlive`, `refillTo`) VALUES
(107, 'Zul\'Drak - Drakkari Skullcrushers', 0, 15, 20);

DELETE FROM `spawn_group` WHERE `groupId` = 107;
INSERT INTO `spawn_group` (`groupId`, `spawnType`, `spawnId`) VALUES
(107, 0, 112210),
(107, 0, 112218),
(107, 0, 112221),
(107, 0, 112225),
(107, 0, 112226),
(107, 0, 112227),
(107, 0, 112228),
(107, 0, 112266),
(107, 0, 112267),
(107, 0, 112268),
(107, 0, 112269),
(107, 0, 112270),
(107, 0, 112271),
(107, 0, 112272),
(107, 0, 112273),
(107, 0, 112274),
(107, 0, 112275),
(107, 0, 112276),
(107, 0, 112277),
(107, 0, 112278),
(107, 0, 112279),
(107, 0, 112280),
(107, 0, 112281),
(107, 0, 112282),
(107, 0, 112283),
(107, 0, 112284),
(107, 0, 112285),
(107, 0, 112286),
(107, 0, 112287),
(107, 0, 112288),
(107, 0, 112289),
(107, 0, 112290),
(107, 0, 112291),
(107, 0, 112292),
(107, 0, 112293),
(107, 0, 112294),
(107, 0, 112295),
(107, 0, 112296),
(107, 0, 112297),
(107, 0, 112298),
(107, 0, 112299),
(107, 0, 112300),
(107, 0, 112301),
(107, 0, 112302),
(107, 0, 112303),
(107, 0, 112304),
(107, 0, 112305),
(107, 0, 112306),
(107, 0, 112311);
