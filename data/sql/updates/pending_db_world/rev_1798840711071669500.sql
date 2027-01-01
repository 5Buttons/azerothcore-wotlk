-- Summon Gauntlet Mobs Periodic (normal)
DELETE FROM `spell_script_names` WHERE `spell_id` = 48630;
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(48630, 'spell_summon_gauntlet_mobs_periodic');
