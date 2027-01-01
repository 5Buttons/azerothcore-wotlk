/*
 * This file is part of the AzerothCore Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify it under
 * the terms of the GNU General Public License as published by the Free Software
 * Foundation; either version 2 of the License, or (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful, but WITHOUT
 * ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
 * FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License along with
 * this program. If not, see <http://www.gnu.org/licenses/>.
 */

#include "SpawnData.h"
#include "gtest/gtest.h"

TEST(SpawnGroupRefillTest, RefillsOnlyBelowTheMinimum)
{
    SpawnGroupTemplateData group{};
    EXPECT_EQ(group.GetRefillCount(0), 0u);

    group.minAlive = 15;
    group.refillTo = 20;
    EXPECT_EQ(group.GetRefillCount(20), 0u);
    EXPECT_EQ(group.GetRefillCount(15), 0u);
    EXPECT_EQ(group.GetRefillCount(14), 6u);
    EXPECT_EQ(group.GetRefillCount(0), 20u);
}
