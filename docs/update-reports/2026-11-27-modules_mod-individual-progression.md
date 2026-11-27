# Update evaluation: modules/mod-individual-progression

- Upstream: https://github.com/ZhengPeiRu21/mod-individual-progression.git
- Pinned (running on ashenvale): `df1016444abcc21d025885282799ba76bebea627` (2026-07-07T23:36:45+02:00)
- Candidate (HEAD): `e1795553d381e561ab5f37585566c22e23cdff73` (2026-11-04T09:09:51+01:00)
- Generated: 2026-11-27T10:18:59Z by scripts/evaluate-update.sh

## Commits between pin and candidate

Count: 13

```
e179555 2026-11-04 fix(Quests): keep the objective text of A Study in Power in the quest log (#1312)
fa35820 2026-11-04 fix(AV): let players mine the veins in Alterac Valley (#1314)
95cc625 2026-11-04 fix(Quests): let Bolvar end Where Kings Walk (#1313)
4933d45 2026-10-20 fix: Scarab Gong offers 'Bang a Gong!' after 'Simply Bang a Gong!' (#1310)
acaa9b3 2026-10-16 fix: stop querying the login database on every damage and heal event (#1308)
c87e666 2026-10-13 feat(AQ): War Effort Commanders report a player's progress (#1307)
60336b3 2026-10-04 fix(AQ40): restore Emperor Vek'lor's physical and taunt immunity (#1305)
723c510 2026-09-30 fix(PvP): stop deleting and re-announcing rank achievements (#1302)
0180b91 2026-09-24 Give raid groups quest credit for the Colossus and warbringer kills (#1304)
9e08782 2026-09-24 fix: allow the homebind teleport that brings a player back into the world (#1303)
752f53f 2026-09-22 fix(Naxxramas): use group raid difficulty when redirecting Naxx40 Nor… (#1301)
977e200 2026-08-30 Update aq_gate_quest.sql
db6e943 2026-08-30 Dun morogh guids for upstream and guid fixes (#1297)
```

## Commits mentioning breaking, rename, remove, deprecate, config, sql

```
e179555 2026-11-04 fix(Quests): keep the objective text of A Study in Power in the quest log (#1312)
fa35820 2026-11-04 fix(AV): let players mine the veins in Alterac Valley (#1314)
95cc625 2026-11-04 fix(Quests): let Bolvar end Where Kings Walk (#1313)
acaa9b3 2026-10-16 fix: stop querying the login database on every damage and heal event (#1308)
60336b3 2026-10-04 fix(AQ40): restore Emperor Vek'lor's physical and taunt immunity (#1305)
723c510 2026-09-30 fix(PvP): stop deleting and re-announcing rank achievements (#1302)
0180b91 2026-09-24 Give raid groups quest credit for the Colossus and warbringer kills (#1304)
977e200 2026-08-30 Update aq_gate_quest.sql
```

## Config keys (.conf.dist)

Keys pinned: 62, candidate: 63

Raw: removed 0, added 1

Keys affected only by the AiPlayerbot to Playerbots prefix rename: 0
Every one of these must be renamed in the mounted conf, or it is silently ignored.

### Really removed (after the rename is factored out): 0
```
```
### Really added (after the rename is factored out): 1
```
individualProgression.conf.dist	IndividualProgression.VanillaPvpKeepAllEarnedTitles
```

### Removed keys that ashenvale's config snapshot actually sets

server-config/ is empty, cross-check skipped. Copy the confs in (SETUP.md step 3) and rerun.

## Database files added (A) or modified (M). Added update files are one-way migrations; whether a modified base file is re-applied to an existing DB is not verified

```
M	data/sql/world/base/aq_gate_quest.sql
M	data/sql/world/base/aq_war_effort.sql
M	data/sql/world/base/av_gameobjects.sql
M	data/sql/world/base/naxx40_gameobjects.sql
M	data/sql/world/base/vanilla_creature_immunities.sql
M	data/sql/world/base/zone_dun_morogh.sql
M	data/sql/world/base/zone_silvermoon.sql
M	data/sql/world/base/zone_stormwind.sql
```

## Changed files, summary

```
 17 files changed, 1265 insertions(+), 240 deletions(-)
```

## Not covered by this script (judge by hand, see docs/UPDATE-EVALUATION.md)

- Whether the other pinned modules still compile against the candidate
- Behaviour changes inside code with the same config keys
- Whether the server's mounted confs use any removed key
