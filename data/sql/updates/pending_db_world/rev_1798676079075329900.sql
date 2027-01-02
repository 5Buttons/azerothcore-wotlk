--
ALTER TABLE `dungeon_access_template` ADD COLUMN `failed_text` TEXT NULL COMMENT 'Replaces the default raid group message, and the minimum level message in print mode 1 only' AFTER `min_avg_item_level`;

UPDATE `dungeon_access_template` SET `failed_text` = 'You must be at least level 65 and in a raid group to enter. You must also have The Burning Crusade installed.' WHERE `id` = 32;
