/*
 * This file is part of the AzerothCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
 * FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
 * more details.
 *
 * You should have received a copy of the GNU General Public License along
 * with this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "Containers.h"
#include "CreatureScript.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "Random.h"
#include "ScriptedCreature.h"
#include "SpellHistory.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "SpellScript.h"
#include "SpellScriptLoader.h"
#include "trial_of_the_crusader.h"
#include <algorithm>
#include <functional>
#include <list>
#include <vector>

enum eAIs
{
    AI_MELEE    = 0,
    AI_RANGED   = 1,
    AI_HEALER   = 2,
    AI_PET      = 3,
};

enum eSharedSpells
{
    SPELL_PVP_TRINKET = 65547,
};

// An ability of a champion, used when it is off cooldown and its selector finds a target
struct FactionChampionSpell
{
    SpellInfo const* Info;
    std::function<Unit*()> SelectTarget;
    Milliseconds InitialCooldown;
    bool IsFiller;                                  // only used when no other ability can be
};

struct boss_faction_championsAI : public ScriptedAI
{
    boss_faction_championsAI(Creature* pCreature, uint32 aitype) : ScriptedAI(pCreature)
    {
        pInstance = pCreature->GetInstanceScript();
        // pets are summoned mid-fight, the instance only releases the champions
        me->SetReactState(aitype == AI_PET ? REACT_AGGRESSIVE : REACT_PASSIVE);
        mAIType = aitype;
        threatTimer = 2000;
        powerTimer = 1000;
    }

    InstanceScript* pInstance;
    uint32 mAIType;
    uint32 threatTimer;
    uint32 powerTimer;

    void JustEngagedWith(Unit* /*who*/) override
    {
        me->SetInCombatWithZone();
        RecalculateThreat();
        if (pInstance)
            pInstance->SetData(TYPE_FACTION_CHAMPIONS_START, 0);

        for (FactionChampionSpell const& spell : _spells)
            if (spell.InitialCooldown > 0ms)
                me->GetSpellHistory()->AddCooldown(spell.Info->Id, 0, spell.InitialCooldown);

        scheduler.CancelAll();
        scheduler.Schedule(1200ms, [this](TaskContext context)
        {
            CastNextSpell();
            context.Repeat(1200ms);
        });
    }

    void AddSpell(uint32 spellId, std::function<Unit*()> selectTarget, Milliseconds initialCooldown = 0ms, bool isFiller = false)
    {
        SpellInfo const* spellInfo = sSpellMgr->AssertSpellInfo(sSpellMgr->GetSpellIdForDifficulty(spellId, me));
        _spells.push_back({ spellInfo, std::move(selectTarget), initialCooldown, isFiller });
    }

    virtual bool CanCast()
    {
        return !me->HasUnitState(UNIT_STATE_CASTING) && !IsCCed();
    }

    void CastNextSpell()
    {
        if (!CanCast())
            return;

        SpellHistory* history = me->GetSpellHistory();
        std::vector<FactionChampionSpell const*> ready;
        for (FactionChampionSpell const& spell : _spells)
            if (history->IsReady(spell.Info) && !history->HasGlobalCooldown(spell.Info))
                ready.push_back(&spell);

        Acore::Containers::RandomShuffle(ready);
        std::stable_partition(ready.begin(), ready.end(), [](FactionChampionSpell const* spell) { return !spell->IsFiller; });

        for (FactionChampionSpell const* spell : ready)
        {
            Unit* target = spell->SelectTarget();
            if (!target || DoCast(target, spell->Info->Id) != SPELL_CAST_OK)
                continue;

            history->AddGlobalCooldown(spell->Info, spell->Info->StartRecoveryTime);
            return;
        }
    }

    // The core starts cooldowns only for players and controlled units
    void OnSpellCast(SpellInfo const* spellInfo) override
    {
        me->GetSpellHistory()->StartCooldown(spellInfo, 0);
    }

    void AttackStart(Unit* who) override
    {
        if (!who)
            return;

        if (mAIType == AI_MELEE || mAIType == AI_PET)
            UnitAI::AttackStart(who);
        else
            UnitAI::AttackStartCaster(who, 18.5f);
    }

    float GetThreatMod(float dist, float  /*armor*/, uint32 health, uint32 /*maxhealth*/, Unit* target)
    {
        /*float mod_health = ((float)health)/maxhealth;
        if (mod_health < 0.4f) mod_health = 0.4f;
        float unimportant_dist = (mAIType == AI_MELEE || mAIType == AI_PET ? 5.0f : 20.0f);
        if (dist > unimportant_dist)
            dist -= unimportant_dist; // compensate melee range
        else
            dist = 0.0f;
        float mod_dist = 25.0f/(25.0f + dist);
        float mod_armor = (mAIType == AI_MELEE || mAIType == AI_PET) ? armor / 16635.0f : 0.0f;
        return mod_dist / ((0.15f+mod_armor)*mod_health);*/

        // TC:
        /*float dist_mod = (mAIType == AI_MELEE || mAIType == AI_PET) ? 15.0f / (15.0f + dist) : 1.0f;
        float armor_mod = (mAIType == AI_MELEE || mAIType == AI_PET) ? armor / 16635.0f : 0.0f;
        float eh = (health + 1) * (1.0f + armor_mod);
        return dist_mod * 30000.0f / eh;*/

        // third try:
        float unimportant_dist = (mAIType == AI_MELEE || mAIType == AI_PET ? 5.0f : 35.0f);
        if (dist > unimportant_dist) dist -= unimportant_dist;
        else dist = 0.0f;
        const float dist_factor = (mAIType == AI_MELEE || mAIType == AI_PET ? 15.0f : 25.0f);
        float mod_dist = dist_factor / (dist_factor + dist); // 0.2 .. 1.0
        float mod_health = health > 40000 ? 2.0f : (60000 - health) / 10000.0f; // 2.0 .. 6.0
        float mod_armor = (mAIType == AI_MELEE || mAIType == AI_PET) ? Unit::CalcArmorReducedDamage(me, target, 10000, nullptr) / 10000.0f : 1.0f;
        return mod_dist * mod_health * mod_armor;
    }

    void RecalculateThreat()
    {
        for (ThreatReference const* ref : me->GetThreatMgr().GetUnsortedThreatList())
        {
            Unit* pUnit = ref->GetVictim();
            if (pUnit && pUnit->IsPlayer() && me->GetThreatMgr().GetThreat(pUnit))
            {
                float threatMod = GetThreatMod(me->GetDistance2d(pUnit), (float)pUnit->GetArmor(), pUnit->GetHealth(), pUnit->GetMaxHealth(), pUnit);
                me->GetThreatMgr().ResetThreat(pUnit);
                me->GetThreatMgr().AddThreat(pUnit, 10000000.0f * threatMod, nullptr, true, true);
            }
        }
    }

    void JustDied(Unit* /*pKiller*/) override
    {
        if (pInstance && mAIType != AI_PET)
            pInstance->SetData(TYPE_FACTION_CHAMPIONS, DONE);
    }

    void KilledUnit(Unit*  /*who*/) override
    {
        if (pInstance)
            pInstance->SetData(TYPE_FACTION_CHAMPIONS_PLAYER_DIED, 1);
    }

    void EnterEvadeMode(EvadeReason /* why */) override
    {
        if (pInstance)
            pInstance->SetData(TYPE_FAILED, 0);
    }

    bool IsCCed()
    {
        // check for stun, fear, etc.
        // for casting, silence, disarm check individually in the ai
        if (me->HasFearAura() || me->isFrozen() || me->HasUnitState(UNIT_STATE_STUNNED) || me->HasUnitState(UNIT_STATE_CONFUSED))
        {
            if (!IsHeroic())
                return true;
            if (me->GetSpellHistory()->HasCooldown(SPELL_PVP_TRINKET))
                return true;
            else
            {
                me->CastSpell(me, SPELL_PVP_TRINKET, false);
                me->GetSpellHistory()->StartCooldown(sSpellMgr->AssertSpellInfo(SPELL_PVP_TRINKET), 0);
            }
        }
        return false;
    }

    Creature* SelectFriend(uint32 spellId, float range, std::function<bool(Creature*)> const& filter = {})
    {
        std::list<Creature*> friends = DoFindFriendlyMissingBuff(range, spellId);
        if (filter)
            friends.remove_if([&filter](Creature* target) { return !filter(target); });

        auto itr = std::max_element(friends.begin(), friends.end(), [](Creature const* left, Creature const* right)
        {
            return left->GetMaxHealth() - left->GetHealth() < right->GetMaxHealth() - right->GetHealth();
        });
        return itr != friends.end() ? *itr : nullptr;
    }

    Creature* SelectFriendToDispel(uint32 spellId, float range)
    {
        SpellInfo const* spellInfo = sSpellMgr->AssertSpellInfo(spellId);
        uint32 dispelMask = 0;
        for (SpellEffectInfo const& effect : spellInfo->Effects)
            if (effect.Effect == SPELL_EFFECT_DISPEL)
                dispelMask |= SpellInfo::GetDispelMask(DispelType(effect.MiscValue));

        return SelectFriend(spellId, range, [this, spellInfo, dispelMask](Creature* target)
        {
            DispelChargesList dispelList;
            target->GetDispellableAuraList(me, dispelMask, dispelList, spellInfo);
            return !dispelList.empty();
        });
    }

    Unit* SelectRandomPlayer(float range, bool withVictim = true)
    {
        return SelectTarget(SelectTargetMethod::Random, 0, range, true, withVictim);
    }

    Unit* SelectRandomPlayerMissingAura(uint32 spellId, float range)
    {
        return SelectTarget(SelectTargetMethod::Random, 0, range, true, true, -int32(sSpellMgr->GetSpellIdForDifficulty(spellId, me)));
    }

    Unit* SelectSelfBelowHealth(uint32 healthPct)
    {
        return HealthBelowPct(healthPct) ? me : nullptr;
    }

    Unit* SelectSelfNearEnemies(float range, uint32 count)
    {
        return EnemiesInRange(range) >= count ? me : nullptr;
    }

    // For abilities that need a weapon
    Unit* SelectVictimIfArmed()
    {
        return me->HasUnitFlag(UNIT_FLAG_DISARMED) ? nullptr : me->GetVictim();
    }

    Unit* SelectSelfIfArmedNearEnemies(float range, uint32 count)
    {
        return me->HasUnitFlag(UNIT_FLAG_DISARMED) ? nullptr : SelectSelfNearEnemies(range, count);
    }

    uint32 EnemiesInRange(float distance)
    {
        uint32 count = 0;
        for (ThreatReference const* ref : me->GetThreatMgr().GetUnsortedThreatList())
        {
            if (Unit* target = ref->GetVictim())
                if (me->GetDistance2d(target) < distance)
                    ++count;
        }
        return count;
    }

    Unit* SelectEnemyCaster(bool casting, float range)
    {
        for (ThreatReference const* ref : me->GetThreatMgr().GetUnsortedThreatList())
        {
            if (Unit* target = ref->GetVictim())
                if (target->getPowerType() == POWER_MANA && (!casting || target->HasUnitState(UNIT_STATE_CASTING)) && me->GetExactDist(target) <= range)
                    return target;
        }
        return nullptr;
    }

    void UpdateAI(uint32 diff) override
    {
        if (!me->IsInCombat())
            return;

        UpdateThreatAndPower(diff);

        if (!UpdateVictim())
            return;

        scheduler.Update(diff);
        UpdateAutoAttack();
    }

    virtual void UpdateAutoAttack()
    {
        DoMeleeAttackIfReady();
    }

    void UpdateThreatAndPower(uint32 diff)
    {
        if (threatTimer <= diff)
        {
            RecalculateThreat();
            threatTimer = urand(8750, 9250);
        }
        else
            threatTimer -= diff;

        if (me->getPowerType() == POWER_MANA )
        {
            if (powerTimer <= diff)
            {
                me->ModifyPower(POWER_MANA, me->GetMaxPower(POWER_MANA) / 3);
                powerTimer = 4000;
            }
            else
                powerTimer -= diff;
        }
        else if (me->getPowerType() == POWER_ENERGY )
        {
            if (powerTimer <= diff)
            {
                me->ModifyPower(POWER_ENERGY, me->GetMaxPower(POWER_ENERGY) / 3);
                powerTimer = 1000;
            }
            else
                powerTimer -= diff;
        }
    }

private:
    std::vector<FactionChampionSpell> _spells;
};

enum eDruidSpells
{
    SPELL_LIFEBLOOM    = 66093,
    SPELL_NOURISH      = 66066,
    SPELL_REGROWTH     = 66067,
    SPELL_REJUVENATION = 66065,
    SPELL_THORNS       = 66068,
    SPELL_TRANQUILITY  = 66086,
    SPELL_BARKSKIN     = 65860,
    SPELL_NATURE_GRASP = 66071,
};

struct npc_toc_druid : public boss_faction_championsAI
{
    npc_toc_druid(Creature* creature) : boss_faction_championsAI(creature, AI_HEALER)
    {
        SetEquipmentSlots(false, 51799, EQUIP_NO_CHANGE, EQUIP_NO_CHANGE);

        AddSpell(SPELL_LIFEBLOOM, [this] { return SelectFriend(SPELL_LIFEBLOOM, 40.0f); });
        AddSpell(SPELL_NOURISH, [this] { return SelectFriend(SPELL_NOURISH, 40.0f); });
        AddSpell(SPELL_REGROWTH, [this] { return SelectFriend(SPELL_REGROWTH, 40.0f); });
        AddSpell(SPELL_REJUVENATION, [this] { return SelectFriend(SPELL_REJUVENATION, 40.0f); });
        AddSpell(SPELL_THORNS, [this] { return SelectFriend(SPELL_THORNS, 30.0f); });
        AddSpell(SPELL_TRANQUILITY, [this] { return SelectSelfBelowHealth(30); });
        AddSpell(SPELL_BARKSKIN, [this] { return SelectSelfBelowHealth(50); });
        AddSpell(SPELL_NATURE_GRASP, [this] { return SelectSelfNearEnemies(8.0f, 1); });
    }
};

enum eShamanSpells
{
    SPELL_HEALING_WAVE   = 66055,
    SPELL_RIPTIDE        = 66053,
    SPELL_SPIRIT_CLEANSE = 66056,
    SPELL_HEROISM        = 65983,
    SPELL_BLOODLUST      = 65980,
    SPELL_HEX            = 66054,
    SPELL_EARTH_SHIELD   = 66063,
    SPELL_EARTH_SHOCK    = 65973,
};

struct npc_toc_shaman : public boss_faction_championsAI
{
    npc_toc_shaman(Creature* creature) : boss_faction_championsAI(creature, AI_HEALER)
    {
        SetEquipmentSlots(false, 49992, EQUIP_NO_CHANGE, EQUIP_NO_CHANGE);

        AddSpell(SPELL_HEALING_WAVE, [this] { return SelectFriend(SPELL_HEALING_WAVE, 40.0f); });
        AddSpell(SPELL_RIPTIDE, [this] { return SelectFriend(SPELL_RIPTIDE, 40.0f); }, 5s);
        AddSpell(SPELL_EARTH_SHIELD, [this] { return SelectFriend(SPELL_EARTH_SHIELD, 40.0f); }, 5s);
        AddSpell(SPELL_SPIRIT_CLEANSE, [this] { return SelectFriendToDispel(SPELL_SPIRIT_CLEANSE, 40.0f); });
        AddSpell(SPELL_HEX, [this] { return SelectRandomPlayer(20.0f); }, 10s);
        AddSpell(SPELL_EARTH_SHOCK, [this] { return SelectEnemyCaster(true, 25.0f); });
        AddSpell(me->GetEntry() == NPC_ALLIANCE_SHAMAN_RESTORATION ? SPELL_HEROISM : SPELL_BLOODLUST, [this] { return me; }, 15s);
    }
};

enum ePaladinSpells
{
    SPELL_HAND_OF_FREEDOM    = 66115,
    SPELL_DIVINE_SHIELD      = 66010,
    SPELL_CLEANSE            = 66116,
    SPELL_FLASH_OF_LIGHT     = 66113,
    SPELL_HOLY_LIGHT         = 66112,
    SPELL_HOLY_SHOCK         = 66114,
    SPELL_HAND_OF_PROTECTION = 66009,
    SPELL_HAMMER_OF_JUSTICE  = 66613,
};

struct npc_toc_paladin : public boss_faction_championsAI
{
    npc_toc_paladin(Creature* creature) : boss_faction_championsAI(creature, AI_HEALER)
    {
        SetEquipmentSlots(false, 50771, 47079, EQUIP_NO_CHANGE);

        AddSpell(SPELL_HOLY_LIGHT, [this] { return SelectFriend(SPELL_HOLY_LIGHT, 40.0f); });
        AddSpell(SPELL_FLASH_OF_LIGHT, [this] { return SelectFriend(SPELL_FLASH_OF_LIGHT, 40.0f); }, 5s);
        AddSpell(SPELL_HOLY_SHOCK, [this] { return SelectFriend(SPELL_HOLY_SHOCK, 40.0f); }, 5s);
        AddSpell(SPELL_CLEANSE, [this] { return SelectFriendToDispel(SPELL_CLEANSE, 40.0f); });
        AddSpell(SPELL_HAND_OF_FREEDOM, [this]
        {
            return SelectFriend(SPELL_HAND_OF_FREEDOM, 30.0f, [](Creature* target)
            {
                return target->HasAuraType(SPELL_AURA_MOD_ROOT) || target->HasAuraType(SPELL_AURA_MOD_DECREASE_SPEED);
            });
        });
        AddSpell(SPELL_HAND_OF_PROTECTION, [this]
        {
            return SelectFriend(SPELL_HAND_OF_PROTECTION, 30.0f, [](Creature* target) { return target->HealthBelowPct(25); });
        });
        AddSpell(SPELL_HAMMER_OF_JUSTICE, [this] { return SelectRandomPlayer(15.0f); }, 15s);
        AddSpell(SPELL_DIVINE_SHIELD, [this] { return SelectSelfBelowHealth(50); });
    }
};

enum ePriestSpells
{
    SPELL_RENEW          = 66177,
    SPELL_SHIELD         = 66099,
    SPELL_FLASH_HEAL     = 66104,
    SPELL_DISPEL         = 65546,
    SPELL_MANA_BURN      = 66100,
    SPELL_PSYCHIC_SCREAM = 65543,
    SPELL_PENANCE        = 66097,
};

struct npc_toc_priest : public boss_faction_championsAI
{
    npc_toc_priest(Creature* creature) : boss_faction_championsAI(creature, AI_HEALER)
    {
        SetEquipmentSlots(false, 49992, EQUIP_NO_CHANGE, EQUIP_NO_CHANGE);

        AddSpell(SPELL_PENANCE, [this] { return SelectFriend(SPELL_PENANCE, 40.0f); });
        AddSpell(SPELL_RENEW, [this] { return SelectFriend(SPELL_RENEW, 40.0f); });
        AddSpell(SPELL_SHIELD, [this] { return SelectFriend(SPELL_SHIELD, 40.0f); });
        AddSpell(SPELL_FLASH_HEAL, [this] { return SelectFriend(SPELL_FLASH_HEAL, 40.0f); });
        AddSpell(SPELL_DISPEL, [this] { return SelectFriendToDispel(SPELL_DISPEL, 30.0f); });
        AddSpell(SPELL_MANA_BURN, [this] { return SelectEnemyCaster(false, 30.0f); });
        AddSpell(SPELL_PSYCHIC_SCREAM, [this] { return SelectSelfNearEnemies(8.0f, 1); }, 10s);
    }
};

enum eShadowPriestSpells
{
    SPELL_SILENCE        = 65542,
    SPELL_VAMPIRIC_TOUCH = 65490,
    SPELL_SW_PAIN        = 65541,
    SPELL_MIND_FLAY      = 65488,
    SPELL_MIND_BLAST     = 65492,
    SPELL_HORROR         = 65545,
    SPELL_DISPERSION     = 65544,
};

struct npc_toc_shadow_priest : public boss_faction_championsAI
{
    npc_toc_shadow_priest(Creature* creature) : boss_faction_championsAI(creature, AI_RANGED)
    {
        SetEquipmentSlots(false, 50040, EQUIP_NO_CHANGE, EQUIP_NO_CHANGE);

        AddSpell(SPELL_MIND_FLAY, [this] { return me->GetVictim(); });
        AddSpell(SPELL_MIND_BLAST, [this] { return me->GetVictim(); });
        AddSpell(SPELL_VAMPIRIC_TOUCH, [this] { return SelectRandomPlayerMissingAura(SPELL_VAMPIRIC_TOUCH, 30.0f); });
        AddSpell(SPELL_SW_PAIN, [this] { return SelectRandomPlayerMissingAura(SPELL_SW_PAIN, 40.0f); });
        AddSpell(SPELL_SILENCE, [this] { return SelectEnemyCaster(false, 30.0f); }, 10s);
        AddSpell(SPELL_HORROR, [this] { return me->GetVictim(); }, 10s);
        AddSpell(SPELL_DISPEL, [this] { return SelectFriendToDispel(SPELL_DISPEL, 30.0f); });
        AddSpell(SPELL_PSYCHIC_SCREAM, [this] { return SelectSelfNearEnemies(8.0f, 1); }, 10s);
        AddSpell(SPELL_DISPERSION, [this] { return SelectSelfBelowHealth(50); });
    }
};

enum eWarlockSpells
{
    SPELL_HELLFIRE                   = 65816,
    SPELL_CORRUPTION                 = 65810,
    SPELL_CURSE_OF_AGONY             = 65814,
    SPELL_CURSE_OF_EXHAUSTION        = 65815,
    SPELL_FEAR                       = 65809,
    SPELL_SEARING_PAIN               = 65819,
    SPELL_SHADOW_BOLT                = 65821,
    SPELL_UNSTABLE_AFFLICTION        = 65812,
    SPELL_UNSTABLE_AFFLICTION_DISPEL = 65813,
    SPELL_DEATH_COIL_WARLOCK         = 65820,
};

struct npc_toc_warlock : public boss_faction_championsAI
{
    npc_toc_warlock(Creature* creature) : boss_faction_championsAI(creature, AI_RANGED)
    {
        SetEquipmentSlots(false, 49992, EQUIP_NO_CHANGE, EQUIP_NO_CHANGE);

        AddSpell(SPELL_CORRUPTION, [this] { return SelectRandomPlayerMissingAura(SPELL_CORRUPTION, 30.0f); });
        AddSpell(SPELL_CURSE_OF_AGONY, [this] { return SelectRandomPlayerMissingAura(SPELL_CURSE_OF_AGONY, 30.0f); });
        AddSpell(SPELL_CURSE_OF_EXHAUSTION, [this] { return SelectRandomPlayerMissingAura(SPELL_CURSE_OF_EXHAUSTION, 30.0f); });
        AddSpell(SPELL_UNSTABLE_AFFLICTION, [this] { return SelectRandomPlayerMissingAura(SPELL_UNSTABLE_AFFLICTION, 30.0f); });
        AddSpell(SPELL_FEAR, [this] { return SelectRandomPlayer(20.0f, false); }, 10s);
        AddSpell(SPELL_HELLFIRE, [this] { return SelectSelfNearEnemies(9.0f, 3); }, 5s);
        AddSpell(SPELL_DEATH_COIL_WARLOCK, [this] { return HealthBelowPct(50) ? me->GetVictim() : nullptr; });
        AddSpell(SPELL_SEARING_PAIN, [this] { return me->GetVictim(); }, 0ms, true);
        AddSpell(SPELL_SHADOW_BOLT, [this] { return me->GetVictim(); }, 0ms, true);
    }

    void JustEngagedWith(Unit* who) override
    {
        boss_faction_championsAI::JustEngagedWith(who);
        DoSummon(NPC_ZHAAGRYM, *me);
    }

    void JustSummoned(Creature* summon) override
    {
        if (Unit* target = summon->SelectNearestTarget(200.0f))
            summon->AI()->AttackStart(target);
    }
};

enum eMageSpells
{
    SPELL_ARCANE_BARRAGE   = 65799,
    SPELL_ARCANE_BLAST     = 65791,
    SPELL_ARCANE_EXPLOSION = 65800,
    SPELL_BLINK            = 65793,
    SPELL_COUNTERSPELL     = 65790,
    SPELL_FROST_NOVA       = 65792,
    SPELL_FROSTBOLT        = 65807,
    SPELL_ICE_BLOCK        = 65802,
    SPELL_POLYMORPH        = 65801,
};

struct npc_toc_mage : public boss_faction_championsAI
{
    npc_toc_mage(Creature* creature) : boss_faction_championsAI(creature, AI_RANGED)
    {
        SetEquipmentSlots(false, 47524, EQUIP_NO_CHANGE, EQUIP_NO_CHANGE);

        AddSpell(SPELL_ARCANE_BARRAGE, [this] { return me->GetVictim(); });
        AddSpell(SPELL_ARCANE_BLAST, [this] { return me->GetVictim(); });
        AddSpell(SPELL_FROSTBOLT, [this] { return me->GetVictim(); });
        AddSpell(SPELL_ARCANE_EXPLOSION, [this] { return SelectSelfNearEnemies(9.0f, 3); });
        AddSpell(SPELL_COUNTERSPELL, [this] { return SelectEnemyCaster(true, 30.0f); }, 5s);
        AddSpell(SPELL_POLYMORPH, [this] { return SelectRandomPlayer(30.0f); }, 10s);
        AddSpell(SPELL_FROST_NOVA, [this] { return SelectSelfNearEnemies(10.0f, 2); });
        AddSpell(SPELL_BLINK, [this] { return SelectSelfNearEnemies(10.0f, 2); });
        AddSpell(SPELL_ICE_BLOCK, [this] { return SelectSelfBelowHealth(25); });
    }
};

enum eHunterSpells
{
    SPELL_AIMED_SHOT     = 65883,
    SPELL_DETERRENCE     = 65871,
    SPELL_EXPLOSIVE_SHOT = 65866,
    SPELL_FROST_TRAP     = 65880,
    SPELL_SHOOT          = 65868,
    SPELL_STEADY_SHOT    = 65867,
    SPELL_WING_CLIP      = 66207,
    SPELL_WYVERN_STING   = 65877,
};

struct npc_toc_hunter : public boss_faction_championsAI
{
    npc_toc_hunter(Creature* creature) : boss_faction_championsAI(creature, AI_RANGED)
    {
        SetEquipmentSlots(false, 47156, EQUIP_NO_CHANGE, 48711);

        AddSpell(SPELL_SHOOT, [this] { return me->GetVictim(); });
        AddSpell(SPELL_STEADY_SHOT, [this] { return me->GetVictim(); });
        AddSpell(SPELL_EXPLOSIVE_SHOT, [this] { return me->GetVictim(); });
        AddSpell(SPELL_AIMED_SHOT, [this] { return me->GetVictim(); });
        AddSpell(SPELL_WING_CLIP, [this] { return me->GetVictim(); });
        AddSpell(SPELL_WYVERN_STING, [this] { return SelectRandomPlayer(35.0f, false); }, 10s);
        AddSpell(SPELL_FROST_TRAP, [this] { return SelectSelfNearEnemies(10.0f, 2); });
        AddSpell(SPELL_DETERRENCE, [this] { return SelectSelfBelowHealth(25); });
    }

    void JustEngagedWith(Unit* who) override
    {
        boss_faction_championsAI::JustEngagedWith(who);
        DoSummon(NPC_CAT, *me);
    }

    void JustSummoned(Creature* summon) override
    {
        if (Unit* target = summon->SelectNearestTarget(200.0f))
            summon->AI()->AttackStart(target);
    }

    bool CanCast() override
    {
        return !me->HasUnitFlag2(UNIT_FLAG2_DISARM_RANGED) && boss_faction_championsAI::CanCast();
    }

    // He shoots instead, also in melee range
    void UpdateAutoAttack() override { }
};

enum eBoomkinSpells
{
    SPELL_WRATH            = 65862,
    SPELL_MOONFIRE         = 65856,
    SPELL_STARFIRE         = 65854,
    SPELL_INSECT_SWARM     = 65855,
    SPELL_ENTANGLING_ROOTS = 65857,
    SPELL_FAERIE_FIRE      = 65863,
    SPELL_CYCLONE          = 65859,
    SPELL_FORCE_OF_NATURE  = 65861,
};

struct npc_toc_boomkin : public boss_faction_championsAI
{
    npc_toc_boomkin(Creature* creature) : boss_faction_championsAI(creature, AI_RANGED)
    {
        SetEquipmentSlots(false, 50966, EQUIP_NO_CHANGE, EQUIP_NO_CHANGE);

        AddSpell(SPELL_INSECT_SWARM, [this] { return SelectRandomPlayerMissingAura(SPELL_INSECT_SWARM, 30.0f); });
        AddSpell(SPELL_FAERIE_FIRE, [this] { return SelectRandomPlayerMissingAura(SPELL_FAERIE_FIRE, 30.0f); });
        AddSpell(SPELL_MOONFIRE, [this] { return SelectRandomPlayerMissingAura(SPELL_MOONFIRE, 30.0f); });
        AddSpell(SPELL_ENTANGLING_ROOTS, [this] { return SelectRandomPlayer(30.0f); }, 5s);
        AddSpell(SPELL_CYCLONE, [this] { return SelectTarget(SelectTargetMethod::MaxDistance, 0, 20.0f, true); }, 10s);
        AddSpell(SPELL_FORCE_OF_NATURE, [this] { return me; }, 30s);
        AddSpell(SPELL_BARKSKIN, [this] { return SelectSelfBelowHealth(50); });
        AddSpell(SPELL_WRATH, [this] { return me->GetVictim(); }, 0ms, true);
        AddSpell(SPELL_STARFIRE, [this] { return me->GetVictim(); }, 0ms, true);
    }

    void JustSummoned(Creature* summon) override
    {
        if (Unit* target = summon->SelectNearestTarget(200.0f))
            summon->AI()->AttackStart(target);
    }
};

enum eWarriorSpells
{
    SPELL_BLADESTORM         = 65947,
    SPELL_INTIMIDATING_SHOUT = 65930,
    SPELL_MORTAL_STRIKE      = 65926,
    SPELL_CHARGE             = 65927,
    SPELL_DISARM             = 65935,
    SPELL_OVERPOWER          = 65924,
    SPELL_SUNDER_ARMOR       = 65936,
    SPELL_SHATTERING_THROW   = 65940,
    SPELL_RETALIATION        = 65932,
};

struct npc_toc_warrior : public boss_faction_championsAI
{
    npc_toc_warrior(Creature* creature) : boss_faction_championsAI(creature, AI_MELEE)
    {
        SetEquipmentSlots(false, 47427, 46964, EQUIP_NO_CHANGE);

        AddSpell(SPELL_MORTAL_STRIKE, [this] { return SelectVictimIfArmed(); });
        AddSpell(SPELL_OVERPOWER, [this] { return SelectVictimIfArmed(); });
        AddSpell(SPELL_SUNDER_ARMOR, [this] { return SelectVictimIfArmed(); });
        AddSpell(SPELL_CHARGE, [this] { return me->GetVictim(); });
        AddSpell(SPELL_DISARM, [this] { return me->GetVictim(); });
        AddSpell(SPELL_BLADESTORM, [this] { return SelectSelfIfArmedNearEnemies(8.0f, 3); }, 10s);
        AddSpell(SPELL_INTIMIDATING_SHOUT, [this] { return SelectSelfNearEnemies(8.0f, 3) ? me->GetVictim() : nullptr; }, 10s);
        AddSpell(SPELL_RETALIATION, [this] { return SelectSelfIfArmedNearEnemies(8.0f, 3); }, 30s);
        AddSpell(SPELL_SHATTERING_THROW, [this] { return SelectShatteringThrowTarget(); });
    }

    Unit* SelectShatteringThrowTarget()
    {
        if (me->HasUnitFlag(UNIT_FLAG_DISARMED))
            return nullptr;

        return SelectTarget(SelectTargetMethod::Random, 0, [this](Unit const* target)
        {
            return target->IsPlayer() && me->IsWithinCombatRange(target, 30.0f) && target->HasAuraType(SPELL_AURA_SCHOOL_IMMUNITY);
        });
    }

    bool CanCast() override
    {
        return !me->HasAura(SPELL_BLADESTORM) && boss_faction_championsAI::CanCast();
    }
};

enum eDeathKnightSpells
{
    SPELL_CHAINS_OF_ICE      = 66020,
    SPELL_DEATH_COIL         = 66019,
    SPELL_DEATH_GRIP         = 66017,
    SPELL_DEATH_GRIP_PULL    = 49560,
    SPELL_FROST_STRIKE       = 66047,
    SPELL_ICEBOUND_FORTITUDE = 66023,
    SPELL_ICY_TOUCH          = 66021,
    SPELL_STRANGULATE        = 66018,
};

struct npc_toc_dk : public boss_faction_championsAI
{
    npc_toc_dk(Creature* creature) : boss_faction_championsAI(creature, AI_MELEE)
    {
        SetEquipmentSlots(false, 47518, 51021, EQUIP_NO_CHANGE);

        AddSpell(SPELL_ICY_TOUCH, [this] { return me->GetVictim(); });
        AddSpell(SPELL_FROST_STRIKE, [this] { return SelectVictimIfArmed(); });
        AddSpell(SPELL_DEATH_COIL, [this] { return me->GetVictim(); });
        AddSpell(SPELL_CHAINS_OF_ICE, [this] { return me->GetVictim(); }, 5s);
        AddSpell(SPELL_DEATH_GRIP, [this]() -> Unit*
        {
            Unit* victim = me->GetVictim();
            return victim && me->GetDistance2d(victim) >= 12.0f ? victim : nullptr;
        }, 10s);
        AddSpell(SPELL_STRANGULATE, [this] { return SelectEnemyCaster(false, 30.0f); }, 5s);
        AddSpell(SPELL_ICEBOUND_FORTITUDE, [this] { return SelectSelfBelowHealth(50); });
    }
};

enum eRogueSpells
{
    SPELL_FAN_OF_KNIVES = 65955,
    SPELL_BLIND         = 65960,
    SPELL_CLOAK         = 65961,
    SPELL_BLADE_FLURRY  = 65956,
    SPELL_SHADOWSTEP    = 66178,
    SPELL_HEMORRHAGE    = 65954,
    SPELL_EVISCERATE    = 65957,
    SPELL_WOUND_POISON  = 65962,
};

struct npc_toc_rogue : public boss_faction_championsAI
{
    npc_toc_rogue(Creature* creature) : boss_faction_championsAI(creature, AI_MELEE)
    {
        SetEquipmentSlots(false, 47422, 49982, EQUIP_NO_CHANGE);
        me->setPowerType(POWER_ENERGY);

        AddSpell(SPELL_HEMORRHAGE, [this] { return SelectVictimIfArmed(); });
        AddSpell(SPELL_EVISCERATE, [this] { return SelectVictimIfArmed(); }, 10s);
        AddSpell(SPELL_SHADOWSTEP, [this] { return me->GetVictim(); }, 10s);
        AddSpell(SPELL_FAN_OF_KNIVES, [this] { return SelectSelfIfArmedNearEnemies(10.0f, 3); });
        AddSpell(SPELL_BLIND, [this] { return SelectTarget(SelectTargetMethod::MinThreat, 0, 20.0f, true); }, 10s);
        AddSpell(SPELL_CLOAK, [this] { return me; });
        AddSpell(SPELL_BLADE_FLURRY, [this] { return me->HasUnitFlag(UNIT_FLAG_DISARMED) ? nullptr : me; });
    }

    void DamageDealt(Unit* victim, uint32& damage, DamageEffectType damageType, SpellSchoolMask /*damageSchoolMask*/) override
    {
        if (damageType != DIRECT_DAMAGE || !damage || !roll_chance_i(30))
            return;

        // Cast on the next update, the hit is still being dealt
        scheduler.Schedule(0ms, [this, guid = victim->GetGUID()](TaskContext /*context*/)
        {
            if (Unit* target = ObjectAccessor::GetUnit(*me, guid))
                DoCast(target, SPELL_WOUND_POISON, true);
        });
    }
};

enum eEnhShamanSpells
{
    SPELL_EARTH_SHOCK_ENH = 65973,
    SPELL_LAVA_LASH       = 65974,
    SPELL_STORMSTRIKE     = 65970,
    SPELL_GROUNDING_TOTEM = 65989,
    SPELL_WINDFURY_TOTEM  = 65990,
    SPELL_TREMOR_TOTEM    = 65992,
};

struct npc_toc_enh_shaman : public boss_faction_championsAI
{
    npc_toc_enh_shaman(Creature* creature) : boss_faction_championsAI(creature, AI_MELEE)
    {
        SetEquipmentSlots(false, 51803, 48013, EQUIP_NO_CHANGE);
        me->SetStatPctModifier(UNIT_MOD_DAMAGE_OFFHAND, TOTAL_PCT, 1.0f);
        me->UpdateDamagePhysical(OFF_ATTACK);

        AddSpell(SPELL_LAVA_LASH, [this] { return me->HasUnitFlag2(UNIT_FLAG2_DISARM_OFFHAND) ? nullptr : me->GetVictim(); });
        AddSpell(SPELL_STORMSTRIKE, [this] { return me->HasUnitFlag2(UNIT_FLAG2_DISARM_OFFHAND) ? SelectVictimIfArmed() : me->GetVictim(); });
        AddSpell(SPELL_EARTH_SHOCK_ENH, [this] { return SelectEnemyCaster(true, 25.0f); });
        AddSpell(me->GetEntry() == NPC_ALLIANCE_SHAMAN_ENHANCEMENT ? SPELL_HEROISM : SPELL_BLOODLUST, [this] { return me; }, 15s);
        AddSpell(SPELL_GROUNDING_TOTEM, [this] { return me; });
        AddSpell(SPELL_WINDFURY_TOTEM, [this] { return HasTotem(SUMMON_SLOT_TOTEM_AIR) ? nullptr : me; });
        AddSpell(SPELL_TREMOR_TOTEM, [this] { return HasTotem(SUMMON_SLOT_TOTEM_EARTH) ? nullptr : me; });
    }

    bool HasTotem(uint32 slot)
    {
        Creature* totem = ObjectAccessor::GetCreature(*me, me->m_SummonSlot[slot]);
        return totem && totem->IsAlive();
    }
};

enum eRetroPaladinSpells
{
    SPELL_AVENGING_WRATH         = 66011,
    SPELL_CRUSADER_STRIKE        = 66003,
    SPELL_DIVINE_STORM           = 66006,
    SPELL_HAMMER_OF_JUSTICE_RET  = 66007,
    SPELL_HAND_OF_PROTECTION_RET = 66009,
    SPELL_JUDGEMENT_OF_COMMAND   = 66005,
    SPELL_REPENTANCE             = 66008,
};

struct npc_toc_retro_paladin : public boss_faction_championsAI
{
    npc_toc_retro_paladin(Creature* creature) : boss_faction_championsAI(creature, AI_MELEE)
    {
        SetEquipmentSlots(false, 47519, EQUIP_NO_CHANGE, EQUIP_NO_CHANGE);

        AddSpell(SPELL_CRUSADER_STRIKE, [this] { return SelectVictimIfArmed(); });
        AddSpell(SPELL_JUDGEMENT_OF_COMMAND, [this] { return me->GetVictim(); });
        AddSpell(SPELL_DIVINE_STORM, [this] { return SelectSelfIfArmedNearEnemies(5.0f, 3); });
        AddSpell(SPELL_HAMMER_OF_JUSTICE_RET, [this] { return me->GetVictim(); }, 15s);
        AddSpell(SPELL_REPENTANCE, [this] { return SelectTarget(SelectTargetMethod::MinThreat, 0, 20.0f, true); }, 10s);
        AddSpell(SPELL_AVENGING_WRATH, [this] { return me; }, 10s);
        AddSpell(SPELL_HAND_OF_PROTECTION_RET, [this]
        {
            return SelectFriend(SPELL_HAND_OF_PROTECTION_RET, 30.0f, [](Creature* target) { return target->HealthBelowPct(25); });
        });
        AddSpell(SPELL_DIVINE_SHIELD, [this] { return SelectSelfBelowHealth(50); });
    }
};

enum eWarlockPetSpells
{
    SPELL_DEVOUR_MAGIC = 67518,
    SPELL_SPELL_LOCK   = 67519,
};

struct npc_toc_pet_warlock : public boss_faction_championsAI
{
    npc_toc_pet_warlock(Creature* creature) : boss_faction_championsAI(creature, AI_PET)
    {
        AddSpell(SPELL_DEVOUR_MAGIC, [this] { return me->GetVictim(); });
        AddSpell(SPELL_SPELL_LOCK, [this] { return SelectEnemyCaster(true, 30.0f); });
    }

    void EnterEvadeMode(EvadeReason /* why */) override
    {
        me->DespawnOrUnsummon();
    }
};

enum eHunterPetSpells
{
    SPELL_CLAW = 67793,
};

struct npc_toc_pet_hunter : public boss_faction_championsAI
{
    npc_toc_pet_hunter(Creature* creature) : boss_faction_championsAI(creature, AI_PET)
    {
        AddSpell(SPELL_CLAW, [this] { return me->GetVictim(); });
    }

    void EnterEvadeMode(EvadeReason /* why */) override
    {
        me->DespawnOrUnsummon();
    }
};

class spell_faction_champion_warl_unstable_affliction_aura : public AuraScript
{
    PrepareAuraScript(spell_faction_champion_warl_unstable_affliction_aura);

    bool Validate(SpellInfo const* /*spell*/) override
    {
        return ValidateSpellInfo({ SPELL_UNSTABLE_AFFLICTION_DISPEL });
    }

    void HandleDispel(DispelInfo* dispelInfo)
    {
        if (Unit* caster = GetCaster())
            caster->CastSpell(dispelInfo->GetDispeller(), SPELL_UNSTABLE_AFFLICTION_DISPEL, true, nullptr, GetEffect(EFFECT_0));
    }

    void Register() override
    {
        AfterDispel += AuraDispelFn(spell_faction_champion_warl_unstable_affliction_aura::HandleDispel);
    }
};

// 66017, 68753, 68754, 68755 - Death Grip
class spell_faction_champion_death_grip : public SpellScript
{
    PrepareSpellScript(spell_faction_champion_death_grip);

    bool Validate(SpellInfo const* /*spell*/) override
    {
        return ValidateSpellInfo({ SPELL_DEATH_GRIP_PULL });
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Unit* caster = GetCaster();
        Unit* target = GetHitUnit();
        if (!caster || !target)
            return;

        // A reflected grip hits its own caster: the reflecting target grips the caster instead
        if (target == caster)
        {
            if (Unit* reflector = GetExplTargetUnit())
                reflector->CastSpell(caster, SPELL_DEATH_GRIP_PULL, true);

            return;
        }

        caster->CastSpell(target, SPELL_DEATH_GRIP_PULL, true);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_faction_champion_death_grip::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

void AddSC_boss_faction_champions()
{
    RegisterTrialOfTheCrusaderCreatureAI(npc_toc_druid);
    RegisterTrialOfTheCrusaderCreatureAI(npc_toc_shaman);
    RegisterTrialOfTheCrusaderCreatureAI(npc_toc_paladin);
    RegisterTrialOfTheCrusaderCreatureAI(npc_toc_priest);
    RegisterTrialOfTheCrusaderCreatureAI(npc_toc_shadow_priest);
    RegisterTrialOfTheCrusaderCreatureAI(npc_toc_mage);
    RegisterTrialOfTheCrusaderCreatureAI(npc_toc_warlock);
    RegisterTrialOfTheCrusaderCreatureAI(npc_toc_hunter);
    RegisterTrialOfTheCrusaderCreatureAI(npc_toc_boomkin);
    RegisterTrialOfTheCrusaderCreatureAI(npc_toc_warrior);
    RegisterTrialOfTheCrusaderCreatureAI(npc_toc_dk);
    RegisterTrialOfTheCrusaderCreatureAI(npc_toc_rogue);
    RegisterTrialOfTheCrusaderCreatureAI(npc_toc_enh_shaman);
    RegisterTrialOfTheCrusaderCreatureAI(npc_toc_retro_paladin);
    RegisterTrialOfTheCrusaderCreatureAI(npc_toc_pet_warlock);
    RegisterTrialOfTheCrusaderCreatureAI(npc_toc_pet_hunter);
    RegisterSpellScript(spell_faction_champion_warl_unstable_affliction_aura);
    RegisterSpellScript(spell_faction_champion_death_grip);
}
