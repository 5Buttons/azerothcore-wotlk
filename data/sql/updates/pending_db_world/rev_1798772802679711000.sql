-- Highlord Tirion Fordring (36095): tribute chest line after Anub'arak (broadcast text 36134)
DELETE FROM `creature_text` WHERE `CreatureID` = 36095 AND `GroupID` = 1 AND `ID` = 0;
INSERT INTO `creature_text` (`CreatureID`, `GroupID`, `ID`, `Text`, `Type`, `Language`, `Probability`, `Emote`, `Duration`, `Sound`, `BroadcastTextId`, `TextRange`, `comment`) VALUES
(36095, 1, 0, 'Champions, you''ve defeated the Trial of the Grand Crusader! Only the most battle tested adventurers could ever hope to complete this Trial. I present to you this tribute chest as a well deserved reward! May the contents serve you well in our upcoming campaign against Arthas in the heart of Icecrown Citadel!', 14, 0, 100, 0, 0, 0, 36134, 0, 'Highlord Tirion Fordring');

-- Both lines belong to 36095, the Tirion upstairs (34996) no longer says them
DELETE FROM `creature_text` WHERE `CreatureID` = 34996 AND `GroupID` IN (17, 18);
DELETE FROM `creature_text_locale` WHERE (`CreatureID` = 36095 AND `GroupID` = 1) OR (`CreatureID` = 34996 AND `GroupID` IN (17, 18));
