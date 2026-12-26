-- The core no longer cuts the kill XP of creatures with HealthModifier <= 0.75: keep their XP in ExperienceModifier.
-- Entries measured from sniffs (2026_09_27_06.sql) already hold their full XP factor, which is never 1.
-- Written so that running it again changes nothing.
UPDATE `creature_template` SET `ExperienceModifier` = `HealthModifier`
WHERE `ExperienceModifier` = 1 AND `HealthModifier` BETWEEN 0 AND 0.75;

-- Entries with another ExperienceModifier: old value * HealthModifier
UPDATE `creature_template` SET `ExperienceModifier` = 0.005 * `HealthModifier` WHERE `entry` = 10925;
UPDATE `creature_template` SET `ExperienceModifier` = 0.25 * `HealthModifier`
WHERE `entry` IN (6575, 9496, 10411, 14386, 16230);
UPDATE `creature_template` SET `ExperienceModifier` = 0.5 * `HealthModifier`
WHERE `entry` IN (7076, 7077, 7309, 8477, 8615, 9157, 10387, 10389, 10441, 10461, 11460, 11466, 12473, 14350, 14396,
15546, 15720, 16286);
UPDATE `creature_template` SET `ExperienceModifier` = 1.25 * `HealthModifier`
WHERE `entry` IN (11446, 19523, 19524, 20572, 20573, 29637, 32778);
UPDATE `creature_template` SET `ExperienceModifier` = 2.25 * `HealthModifier`
WHERE `entry` IN (16153, 16159, 16169, 16388, 16426, 16488, 16806, 16811, 16812, 16813, 16814, 16815, 16816, 17161,
17518, 17611, 25956, 25957, 25958, 25959);
UPDATE `creature_template` SET `ExperienceModifier` = 2.5 * `HealthModifier`
WHERE `entry` IN (26736, 26761, 29340, 30518, 30521, 31587, 32593, 39190, 39287, 39288, 39289);
