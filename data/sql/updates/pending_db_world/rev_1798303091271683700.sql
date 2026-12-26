-- The core no longer cuts the kill XP of creatures with HealthModifier <= 0.75: keep their XP in ExperienceModifier.
-- The excluded entries already have their full XP factor measured from sniffs (2026_09_27_06.sql).
UPDATE `creature_template` SET `ExperienceModifier` = `ExperienceModifier` * `HealthModifier`
WHERE `HealthModifier` BETWEEN 0 AND 0.75 AND `entry` NOT IN
(16903, 16950, 18122, 18123, 18207, 18211, 18212, 18978, 19136, 19733, 20079, 20090, 20887, 21300, 25433, 25718, 28098);
