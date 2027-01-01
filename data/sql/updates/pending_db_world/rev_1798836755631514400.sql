-- Spawn groups can hold a minimum of living creatures
ALTER TABLE `spawn_group_template`
  ADD COLUMN `minAlive` int unsigned NOT NULL DEFAULT 0 COMMENT 'A death that leaves fewer living creatures respawns random dead members at once, 0 = never' AFTER `groupFlags`,
  ADD COLUMN `refillTo` int unsigned NOT NULL DEFAULT 0 COMMENT 'Living creatures after such a refill, at least minAlive' AFTER `minAlive`;

-- Drakkari Skullcrusher (quest 12690 Fuel for the Fire): below 15 alive, refilled to 20 (sniffs, builds 71317 and 71586)
DELETE FROM `spawn_group_template` WHERE `groupId` = 119;
INSERT INTO `spawn_group_template` (`groupId`, `groupName`, `groupFlags`, `minAlive`, `refillTo`) VALUES
(119, 'Zul\'Drak - Drakkari Skullcrushers', 0, 15, 20);

DELETE FROM `spawn_group` WHERE `groupId` = 119;
INSERT INTO `spawn_group` (`groupId`, `spawnType`, `spawnId`) VALUES
(119, 0, 112210),
(119, 0, 112218),
(119, 0, 112221),
(119, 0, 112225),
(119, 0, 112226),
(119, 0, 112227),
(119, 0, 112228),
(119, 0, 112266),
(119, 0, 112267),
(119, 0, 112268),
(119, 0, 112269),
(119, 0, 112270),
(119, 0, 112271),
(119, 0, 112272),
(119, 0, 112273),
(119, 0, 112274),
(119, 0, 112275),
(119, 0, 112276),
(119, 0, 112277),
(119, 0, 112278),
(119, 0, 112279),
(119, 0, 112280),
(119, 0, 112281),
(119, 0, 112282),
(119, 0, 112283),
(119, 0, 112284),
(119, 0, 112285),
(119, 0, 112286),
(119, 0, 112287),
(119, 0, 112288),
(119, 0, 112289),
(119, 0, 112290),
(119, 0, 112291),
(119, 0, 112292),
(119, 0, 112293),
(119, 0, 112294),
(119, 0, 112295),
(119, 0, 112296),
(119, 0, 112297),
(119, 0, 112298),
(119, 0, 112299),
(119, 0, 112300),
(119, 0, 112301),
(119, 0, 112302),
(119, 0, 112303),
(119, 0, 112304),
(119, 0, 112305),
(119, 0, 112306),
(119, 0, 112311);
