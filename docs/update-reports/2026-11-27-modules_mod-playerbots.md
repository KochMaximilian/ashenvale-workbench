# Update evaluation: modules/mod-playerbots

- Upstream: https://github.com/mod-playerbots/mod-playerbots.git
- Pinned (running on ashenvale): `8d9f6aa6bc6d45f9ae0ee0675b9b1f8aa6937312` (2026-08-14T08:36:22-07:00)
- Candidate (HEAD): `63a27bf038a2215dc96d82b6a4b5027d4e8e9273` (2026-11-20T17:55:03-08:00)
- Generated: 2026-11-27T10:19:07Z by scripts/evaluate-update.sh

## Commits between pin and candidate

Count: 238

```
63a27bf 2026-11-20 Merge pull request #3069 from mod-playerbots/test-staging
f16278f 2026-11-20 fix(Bot/Engine): Check fopen before writing the test log (#3070)
889e9dd 2026-11-14 feat(Raid/AQ40): Add Temple of Ahn'Qiraj raid strategy (#3055)
46d687e 2026-11-14 feat(stats): Add racial weapon bonuses to bot weapon scoring (#2989)
12a2182 2026-11-14 feat(Raid/ZG): Kill the Thekal trio together (#2990)
10001e9 2026-11-14 feat(Raid/BT): Rewrite Black Temple Strategy (#3015)
cce9a54 2026-11-14 fix(Bot): Do not dispel Dreamless Sleep potions (#3024)
7519aea 2026-11-13 fix(Ai/BG): Do not resurrect party members in battlegrounds (#2993)
2955820 2026-11-13 fix(Ai/BG): Keep WSG flag-room defenders in reachable spots (#3054)
55c63d4 2026-11-13 fix(Ai/Base): Don't use quest-starting items in combat (#3053)
7012559 2026-11-13 fix(rpg): don't count combat time toward the travel stuck teleport (#3032)
ecc4a53 2026-11-13 Merge pull request #3051 from mod-playerbots/test-staging
1e672ff 2026-11-07 feat(rpg): visit nearby quest givers during flight travel (#3026)
2f108b4 2026-11-07 fix(Ai/Raid): Rework system for stopping and holding attacks and spells (#3040)
45251c6 2026-11-06 fix(Ai/Druid): Make blanketing actions inherit from CastHealingSpellAction (#3041)
4ab4c8b 2026-11-06 fix(travel): don't crash on quest objectives with a missing creature template (#3027)
9c94a82 2026-11-06 refactor(Bot): Add a cheaper replacement for FindTargetValue (#3023)
d68a82b 2026-11-06 fix(Raid/BWL): Keep a tank on Nefarian and clear the Bone Constructs first (#3021)
d15fbfc 2026-11-06 fix(Class): Keep knockbacks out of dungeons and raids (#3016)
3966f68 2026-11-06 fix(Travel): Use a real spawn as each grind spot (#3012)
cb646bf 2026-11-06 fix(Bot/Factory): Check the Dual Wield talent with HasTalent (#2999)
c6e2e71 2026-11-06 fix(Ai/Paladin): Keep Holy Shield up on protection paladin tanks (#2988)
c152e4c 2026-11-06 Rewrite and fix the broken unqiue/unique-equipped loot roll logic. (#2984)
2b8113c 2026-11-06 Rewrite eat/drink system (#2982)
df6d60b 2026-11-06 fix(Raid/MC): Hold attacks into Majordomo's reflection, kill healers first (#2980)
d4cd5ca 2026-11-06 feat(RandomBot): Try nearby levels in player-zone concentration (#2937)
47e19d3 2026-11-06 fix(Bot/Reaction): Use CastStop when a reaction interrupts a cast (#3029)
405f811 2026-11-05 Merge pull request #3039 from mod-playerbots/test-staging
09da76b 2026-11-02 feat: Rewrite bot periodic login rotation to a non-accounts-based system (#2774)
83e2da0 2026-11-02 Fix latent spell double free in CastSpell and debug command gate bypass (#3008)
39d9bda 2026-11-01 fix(Bot): Reapply instance strategies after relog/reboot (#3003)
22a3530 2026-10-31 fix(Bot): Prevent eating and drinking while control is lost (#3002)
05746e2 2026-10-31 feat(Bot/Craft): Share profession links with recipes (#2964)
e72af22 2026-10-31 Clean up disallowed GO config and add apple bob (#2998)
9ea3dc7 2026-10-31 Fix bots never joining battlegrounds after 20.7 days of server uptime (#2983)
7c1c98c 2026-10-31 feat(Raid/ZG): Add a Zul'Gurub strategy, keep Poisonous Blood on Hakkar (#2981)
75b8c22 2026-10-31 fix(Raid/BWL): Handle Nefarian's priest and shaman class calls (#2979)
b4da34a 2026-10-31 fix(Raid/BWL): Add the fire resistance aura on Chromaggus (#2978)
814a8ee 2026-10-31 fix(Bot): Check CanHaveThreatList before querying ThreatManager::GetCurrentVictim (#2976)
64f10d3 2026-10-31 fix(Bot): Prevent group buff spam on low-level party members (#2975)
dc5745c 2026-10-31 feat(bot): consolidate partial item stacks after selling (#2950)
9b4588c 2026-10-31 feat(Bot): Value threat-reduction and magic-resistance enchants per role (#2942)
5ed9792 2026-10-31 fix(rpg): prioritise nearby quest givers over grinding (#2928)
d30d836 2026-10-31 fix(Ai/BG): Stable AV objectives, gathered boss pushes and node retakes (#2906)
8001d7c 2026-10-31 Paladin blessing rework (#2530)
05a1f6f 2026-10-30 Merge pull request #3011 from mod-playerbots/test-staging
acec521 2026-10-29 feat(Raid): Pick raid class roles in one place and announce them (#3004)
6b2b8ef 2026-10-29 CI/review Change config requriements (#3001)
1bad498 2026-10-29 CI: skip build workflows on draft PRs (#3010)
655f3d9 2026-10-29 Updated PR template (#3000)
1f9dd40 2026-10-23 fix(itemusage): keep only class-spell reagents and the best poison (#2948)
32ca30a 2026-10-23 feat(teleport): add quest-giver destinations to idle random bot teleports (#2785)
8b0ee3e 2026-10-23 feat(stats): value set bonus spells instead of a flat completeness multiplier (#2947)
3eb94de 2026-10-23 feat(vendor): auto sell/buy/repair at vendors via NewRpg (#2949)
1a01979 2026-10-22 feat(calc): show per-stat score breakdown in calc (#2946)
0ddd5bc 2026-10-22 fix(Locales): add spanish esMX translations for ai_playerbot_texts (#2941)
d9784f7 2026-10-22 feat(rpg): make the new-RPG target search distance configurable (#2930)
52178c7 2026-10-22 refactor(Raid/TBC): Lock encounter state and find bosses by entry for some multipliers (#2943)
6f18161 2026-10-22 fix: Remove STRATEGY_TYPE_HEAL from offheal paladin strategy (#2973)
e423622 2026-10-22 fix(loot): client-parity gameobject interaction and loot selection (#2886)
eff7e47 2026-10-22 feat(rpg): track detailed quest statistics and dump them as JSON (#2919)
ef208b8 2026-10-22 feat(command): add .playerbots exec and .playerbots inspect (#2920)
0875218 2026-10-22 Fix(config): Invalid ratio and population values guards (#2957)
aa5b17a 2026-10-22 fix(loot): improve loot selection, approach and opening (#2915)
1c6cf8f 2026-10-22 fix(reaction): engage own attacker without the attackers cache (#2918)
1181b61 2026-10-22 feat(talents): opt-in talent spending for player-controlled bots (#2897)
a1d2b36 2026-10-22 (feat) WSG Tactics (#2893)
7ed83ad 2026-10-22 Stop bot-only BG instances from sustaining bot queue demand (#2853)
60cc3f3 2026-10-22 feat(stats): value more aura/effect/enchant types and honor level scaling (#2868)
94b03d9 2026-10-22 feat(quest): use quest-starting items to start quests (#2782)
e88cc40 2026-10-22 Merge pull request #2962 from mod-playerbots/test-staging
d829386 2026-10-20 feat(Text): Support module-registered locales in bot texts and names (#2961)
ab2346d 2026-10-19 refactor(Db): Override CreateAsyncConnection for async connections (#2960)
eb62ce6 2026-10-19 fix(Bot): Exclude player-mastered bots from battleground commands (#2932)
68f1e79 2026-10-16 Fix Arcane Blast inheritance and delete unused trigger (#2938)
f7f2bef 2026-10-16 fix(RandomBot): Fix a data race and filters in zone concentration (#2936)
5cf4908 2026-10-16 fix(BG): Synchronize strategy map access (#2935)
fe1733a 2026-10-16 Move shared Rogue strategies to GenericRogueStrategy (#2933)
b035e16 2026-10-16 Fix min random /roll from 0 up to 1. (#2927)
e3bac98 2026-10-16 fix(Raid/TBC): encounter fixes across eight bosses + strategy wiring cleanup (#2926)
55e0c6f 2026-10-16 fix(Bot): Gear under the gear score limit instead of grey and white (#2924)
fe30979 2026-10-16 fix(Bot): Skip zero-value enchants and score armor enchants as armor (#2914)
ff339f5 2026-10-16 fix(Bot/Factory): Remove obsolete ammo before restocking (#2909)
766ff73 2026-10-16 fix(text): replace longer placeholders first (#2887)
4a30da4 2026-10-16 Fix bot arena teams mixing level brackets: members must be in the captain's arena bracket (#2862)
d750b4b 2026-10-16 Merge pull request #2931 from mod-playerbots/test-staging
51ec884 2026-10-12 fix(bots): pad bot item links to the nine-field client format (#2907)
c12e5f0 2026-10-12 fix(Locales): add spanish esES translations for ai_playerbot_texts (#2900)
0d53076 2026-10-12 Extend target exclusions to RTI and AoE (#2912)
9b2214e 2026-10-12 fix(maintenance): restrict energize potions to mana potions (#2894)
c0b7a50 2026-10-12 fix(Bot): Honour LimitTalentsExpansion in "talents spec" and "apply" (#2913)
a564e39 2026-10-12 fix(Bot): Cap start-zone graveyards by bot level (#2882)
c9398d1 2026-10-12 fix(rpg): guard against a despawned quest giver in SearchQuestGiverAndAcceptOrReward (#2898)
cacd365 2026-10-12 Rewrite Serpentshrine Cavern Strategies (#2892)
c8bc97c 2026-10-12 feat(CORE/LFG): Add expansion cap for random bots (#2881)
a93a56d 2026-10-12 fix(Bot): Allow non-GM players to command random bots in battlegrounds (#2879)
2843645 2026-10-12 feat(Core/Playerbots): add RPG_DO_GATHER gathering status (#2539)
79bd428 2026-10-09 Merge pull request #2903 from mod-playerbots/test-staging
b3a6cdd 2026-10-07 Minor config updates (#2905)
ed54b45 2026-10-06 style(Bot): Rename config members, call PlayerbotAI statics  (#2854)
cf1a2a2 2026-10-05 perf(ai): resolve creature spawn ids from memory instead of the world DB (#2896)
1e72d5f 2026-10-05 fix(Item) Have Heirloom Items scale with level.  (#2821)
7fa0623 2026-10-05 feat Add ReactionEngine (#2800)
9812a12 2026-10-05 Standardize usage of PlayerbotAI* botAI (#2846)
c2f4819 2026-10-05 Fix battleground bots ignoring enemy players as attackers, and related PvP checks (#2855)
81c0516 2026-10-05 fix(loot): Support alternative gameobject locks (#2807)
d5835ac 2026-10-05 Add-locale-aware-guild-and-arena-team-names-for-random-bots-V2 (#2088)
2bd0f91 2026-10-05 Clean up fleeing v1 (#2825)
25b1630 2026-10-05 Align Class Strategy Names + Separate Holy Dps from Disc (#2836)
552069b 2026-10-05 Fix druid tree form spam from blanketing/healer dps strategies (#2845)
cb9b84f 2026-10-05 Fix AV Alliance-only emergency trigger and random-BG strategy rolls (#2859)
9956db5 2026-10-05 Fix EotS flag carriers skipping Fel Reaver and bots turning back at route junctions (#2860)
0bc9f7f 2026-10-05 Fix WSG defender strategy, carrier support and spread (#2857)
a48fb3f 2026-10-05 Fix AB attackers skipping nodes the enemy is assaulting (#2858)
4bb78ba 2026-10-05 Fix IoC siege: vehicles never targeted the gates; Alliance guard check (#2856)
f19e6a8 2026-10-05 fix(Bot): Use ChrRaces faction and name for custom races (#2875)
bf88be3 2026-10-05 fix(Bot): Gate bot mounts on Riding skill (#2884)
7669431 2026-10-05 fix(Ai/Base): Allow ammo usage for ranged classes (#2891)
c583bc2 2026-10-05 fix(Bot/Chat): Stop addon messages from commanding bots (#2872)
f75bf76 2026-10-05 fix(Ai/BG): Guard debug bg command against a missing argument (#2899)
45112ef 2026-10-05 fix(Bot): Resolve chat command senders at dispatch (#2880)
971cddc 2026-10-05 fix: count characters in battlegrounds queues in their assigned brackets (#2850)
5dc162f 2026-10-05 fix(Bot): never read an Item after a call that can free it (#2811)
037c014 2026-10-02 Merge pull request #2873 from mod-playerbots/test-staging
b0cd0ea 2026-10-01 Align with async modular database (#2830)
7a89238 2026-09-30 Update practices re comments for agent guidelines and coderabbit (#2864)
7a1d7a1 2026-09-28 chore(CodeRabbit): Flag multi-line and redundant code comments (#2852)
c1de318 2026-09-25 Clean up BwL & Kara fear strats (#2831)
3c5e1eb 2026-09-25 Fix/arena team assignment (#2823)
9e6a8a9 2026-09-25 feat(pmon): track relevance multipliers (#2737)
74c2138 2026-09-25 Bots can learn spell tomes on command (#2806)
d46a7ba 2026-09-25 Fix/selfbot cheat (#2824)
29c9312 2026-09-25 fix(loot): value quest source items via the core quest-item predicate (#2781)
bee4826 2026-09-25 Fix/warning (#2840)
9e8ceed 2026-09-25 Use ms constant for times + CastTimeMultiplier fix (#2839)
4517bfc 2026-09-25 Fix bots being teleported out of battlegrounds after dying (#2834)
3b1b22b 2026-09-25 feat(Bot): Add AnnounceConsumableUse to silence eat/drink whispers (#2832)
7fcc0ff 2026-09-25 fix(lfg): drop dead packet parsing in AcceptInvitationAction (#2828)
b94e0a9 2026-09-25 Normalize SelfBot naming in comments and messages (#2815)
9af1877 2026-09-25 fix(Bot): build the shared bot contexts once, not on every reload (#2812)
5b3dc4c 2026-09-25 fix(loot): keep item-target casts out of the loot-target GO branch (#2805)
e2cf04c 2026-09-25 fix(addclass): pick a random eligible bot instead of the first one (#2796)
001b885 2026-09-25 fix(loot): open key-locked chests using the key's own use spell (#2780)
039c537 2026-09-25 feat(toc): rework mounted joust combat (#2775)
4981967 2026-09-25 Add target me command (#2763)
741814e 2026-09-25 BWL Boss Strategies: Broodlord, Black Drakes, and Nefarian (#2736)
ddf5488 2026-09-25 Fix/infinite gathering loop (#2638)
7e3e27a 2026-09-25 Fix Issue Eternal Belt Buckle usage #1791 (#1792)
5824bc8 2026-09-25 Remove uneeded SQL and add prefix to custom sql to ensure proper ordering on creation.  (#2835)
97014ee 2026-09-25 Remove obsolete tables and statements (#2818)
1e5add8 2026-09-24 Change bot to headless, use default knockback.  New packet handler (#2792)
cc54f8f 2026-09-24  Replace fork-only core calls with upstream AzerothCore equivalents (#2820)
d8ac0d4 2026-09-24 Change Roll to a const from the getter (#2770)
56a0f38 2026-09-24 Remove unecesssary custom hooks. (#2765)
2442e91 2026-09-23 Autolabel fix (#2826)
a7951db 2026-09-21 (Ci) remove no anon namespace rule (#2822)
2303eef 2026-09-21 Code rabbit - autolabel (#2813)
7bae1b5 2026-09-20 Merge pull request #2804 from mod-playerbots/test-staging
64f14c3 2026-09-20 Macos build fix (#2809)
e9cc38c 2026-09-18 Dungeon Clean-ups (#2803)
e36f730 2026-09-18 fix(pmon): measure every calculated value, not just the target pickers (#2738)
05473d6 2026-09-18 Bots score item by stats only and correctly value Feral weapons (#2790)
af07882 2026-09-18 Use core modular database functionality (#2793)
3f7b6ab 2026-09-18 fix: stop cyclic craft chains from overflowing the stack (#2777)
32a003e 2026-09-18 Limit gem socketing via maintenance to gems that do not exceed the equipment quality (#2795)
75d7356 2026-09-18 Rewrite Tempest Keep: The Eye Strategies (#2755)
d2aba0f 2026-09-18 Rewrite Hyjal Strategy (#2760)
e7aa139 2026-09-18 Add Hellfire Citadel: Hellfire Ramparts dungeon strategy (#2776)
463b527 2026-09-18 Update Magtheridon Strategy (#2791)
67abdbd 2026-09-18 Rename isLogingout to IsLoggingOut (#2788)
80a6fbe 2026-09-18 AI agents, code review guidelines, and coderabbit. (#2769)
c7fc279 2026-09-18 fix(Bot): re-anchor m_lastFallZ so LFG can teleport bots into a dungeon (#2754)
09a8047 2026-09-18 fix(bots): make random bot account/character deletion work with a remote login database (#2772)
4710eb3 2026-09-18 Remove forward declarations that required core changes. (#2767)
323aa57 2026-09-18 feat(pmon): dump the performance monitor to JSON alongside the table (#2740)
9a12dc7 2026-09-18 Merge pull request #2779 from mod-playerbots/test-staging
619a06f 2026-09-12 Rewrite Zul'Aman Strategy (#2762)
3a8a6e4 2026-09-12 Gruul Bug Fixes & Improvements (#2751)
2c1a704 2026-09-12 Align Rogue strategy names with specs (#2766)
c336f9b 2026-09-11 fix(rpg): let a wandering bot pick up the quest it is standing next to (#2696)
a224093 2026-09-11 Rewrite Vigilance action and trigger to target dps and change inheritance (#2771)
7e9de98 2026-09-11 Fix a crash from a whispered item command, and a wrapping loop counter in parseMoney (#2727)
a22a11c 2026-09-11 fix(chat): guard null PlayerbotAI in HandleCommand (#2713)
b6696bd 2026-09-11 Merge pull request #2752 from mod-playerbots/test-staging
075242f 2026-09-05 [CI/CD] promote warnings to errors. (#2557)
86d0f48 2026-09-04 fix(gundrak): rework the Slad'ran encounter (#2733)
ce244c3 2026-09-04 fix(lfg): count a selfbot as a player in an all bot LFG check (#2743)
dd369c4 2026-09-04 Create GenericRogueStrategy class & refresh poisons in combat (#2750)
b99419c 2026-09-04 Rename "WarrirorAoeStrategy" (#2749)
1e064b4 2026-09-04 Priests cast Fear Ward on the MT (#2748)
e64f750 2026-09-04 "wipe" shouldn't try to kill ghosts (#2742)
6704d55 2026-09-04 feat(selfbot): keep selfbots in the world when the player idles (#2734)
9f13694 2026-09-04 Guard MoveFarTo against issuing a ground move mid-flight (#2710)
5b71503 2026-09-04 Fixes/modifications to AttackersValue::IsPossibleTarget() (#2708)
f119bf4 2026-09-04 fix(bots): skip creature templates with no world spawn when picking pets (#2706)
9ed41a8 2026-09-04 Edits to Auchindoun dungeon strategies (#2702)
9daa24f 2026-09-04 Allow selfbots to be assigned as leader (#2699)
bf6190b 2026-09-04 fix(loot): stop before casting the opening spell instead of casting while moving (#2697)
22b1551 2026-09-04 Replace some calls to fork-specific functions with core equivalents (#2692)
c1fed46 2026-09-04 Fix deleteRandomBotGuilds to match deleteRandomBotArenaTeams behaviour (#2691)
44afe23 2026-09-04 Sell normal quality equipment (#2679)
1fea462 2026-09-04 Fix disabled brackets, arenas, and other guards for Level Brackets (#2667)
8c000df 2026-09-04 feat(mgt): add the tbc-mgt strategy for Magisters' Terrace (#2663)
6dc5148 2026-09-04 fix(rpg): fill shared npc-flag lists at static init (#2619)
02207b5 2026-09-04 Playerbots learning all professions instead of only two primary professions  #2614 (#2615)
164335f 2026-09-04 feat: concentrate random bots in players' current zone (opt-in) (#2531)
8cc9024 2026-09-04 Battleground warning and correctness fix.  (#2741)
b949b50 2026-09-04 Merge pull request #2722 from mod-playerbots/test-staging
a1252c6 2026-08-29 Fix one way nodes, and cross map taxis.  (#2668)
917a22b 2026-08-29 Update code-style check and east-const (#2704)
081157b 2026-08-29 Rework Spell Interrupt Calls in Actions (#2680)
eec84bc 2026-08-28 feat(ub): add Underbog (tbc-ub) dungeon strategy for Hungarfen (#2604)
67387cd 2026-08-28 feat(rogue): use riposte in the combat dps rotation (#2616)
8a98b54 2026-08-28 Rename assistant role parameter (#2700)
134c709 2026-08-28 Last holdout files to be updated from GNU AGPLv3 to GNU GPLv2 (#2693)
b5d14cd 2026-08-28 Fix Blade Flurry trigger and strategy (#2684)
2a417e1 2026-08-28 Delete mana tap references (#2682)
141465d 2026-08-28 Remove GenericAction and copy actions to AttackAction and PetsAction (#2678)
a773b8c 2026-08-28 Naxx: re-enable Heigan safety dance with a time-based fight clock (#2671)
cc57c9c 2026-08-28 fix(Naxx/Thaddius): treat feign-dead Stalagg and Feugen as down (#2669)
9f386de 2026-08-25 Large warnings cleanup (#2703)
2f7d9f7 2026-08-24 Merge pull request #2690 from mod-playerbots/test-staging
b97b7cb 2026-08-24 Revert "fix food/drink delay" (#2701)
00052de 2026-08-22 Fix selfbot trading and trade cancellations (#2651)
90d80ae 2026-08-22 BWL Bot Strategies: fire resistance for the remaining bosses (#2631)
43c96f3 2026-08-22 Rename, Move, and Modify RaidBossHelpers (#2658)
d9ee519 2026-08-22 fix(dungeons): stop the generic cc strategy from firing in 5-man dung… (#2648)
14a2cee 2026-08-22 Refactor Arena team creation (#2637)
163e13b 2026-08-22 MC Improvements (#2573)
7364cd9 2026-08-22 Force rebuff on ready check (#2571)
5397110 2026-08-21 Merge pull request #2661 from mod-playerbots/test-staging
6fb0881 2026-08-15 fix(value): index creature_multispawn alternates and every dropper (#2626)
8e3c12b 2026-08-15 Let bots cast during Kael'thas's Gravity Lapse (#2639)
c6a7d10 2026-08-14 Fixed wait for attack combat state detection (#2650)
7453e2d 2026-08-14 Fix test-staging warnings 8/8/26 + minor formatting changes (#2647)
3285622 2026-08-14 fix(CORE/LFG): keep random bots in the dungeon queue (#2612)
5ad5bb0 2026-08-14 fix food/drink delay (#2607)
caa28a1 2026-08-14 fix: read COUNT(*) as uint64 to silence Field type warning (#2578)
```

## Commits mentioning breaking, rename, remove, deprecate, config, sql

```
889e9dd 2026-11-14 feat(Raid/AQ40): Add Temple of Ahn'Qiraj raid strategy (#3055)
46d687e 2026-11-14 feat(stats): Add racial weapon bonuses to bot weapon scoring (#2989)
12a2182 2026-11-14 feat(Raid/ZG): Kill the Thekal trio together (#2990)
10001e9 2026-11-14 feat(Raid/BT): Rewrite Black Temple Strategy (#3015)
7012559 2026-11-13 fix(rpg): don't count combat time toward the travel stuck teleport (#3032)
1e672ff 2026-11-07 feat(rpg): visit nearby quest givers during flight travel (#3026)
2f108b4 2026-11-07 fix(Ai/Raid): Rework system for stopping and holding attacks and spells (#3040)
45251c6 2026-11-06 fix(Ai/Druid): Make blanketing actions inherit from CastHealingSpellAction (#3041)
4ab4c8b 2026-11-06 fix(travel): don't crash on quest objectives with a missing creature template (#3027)
9c94a82 2026-11-06 refactor(Bot): Add a cheaper replacement for FindTargetValue (#3023)
3966f68 2026-11-06 fix(Travel): Use a real spawn as each grind spot (#3012)
c152e4c 2026-11-06 Rewrite and fix the broken unqiue/unique-equipped loot roll logic. (#2984)
2b8113c 2026-11-06 Rewrite eat/drink system (#2982)
d4cd5ca 2026-11-06 feat(RandomBot): Try nearby levels in player-zone concentration (#2937)
47e19d3 2026-11-06 fix(Bot/Reaction): Use CastStop when a reaction interrupts a cast (#3029)
09da76b 2026-11-02 feat: Rewrite bot periodic login rotation to a non-accounts-based system (#2774)
83e2da0 2026-11-02 Fix latent spell double free in CastSpell and debug command gate bypass (#3008)
22a3530 2026-10-31 fix(Bot): Prevent eating and drinking while control is lost (#3002)
05746e2 2026-10-31 feat(Bot/Craft): Share profession links with recipes (#2964)
e72af22 2026-10-31 Clean up disallowed GO config and add apple bob (#2998)
7c1c98c 2026-10-31 feat(Raid/ZG): Add a Zul'Gurub strategy, keep Poisonous Blood on Hakkar (#2981)
75b8c22 2026-10-31 fix(Raid/BWL): Handle Nefarian's priest and shaman class calls (#2979)
64f10d3 2026-10-31 fix(Bot): Prevent group buff spam on low-level party members (#2975)
dc5745c 2026-10-31 feat(bot): consolidate partial item stacks after selling (#2950)
8001d7c 2026-10-31 Paladin blessing rework (#2530)
acec521 2026-10-29 feat(Raid): Pick raid class roles in one place and announce them (#3004)
6b2b8ef 2026-10-29 CI/review Change config requriements (#3001)
655f3d9 2026-10-29 Updated PR template (#3000)
32ca30a 2026-10-23 feat(teleport): add quest-giver destinations to idle random bot teleports (#2785)
8b0ee3e 2026-10-23 feat(stats): value set bonus spells instead of a flat completeness multiplier (#2947)
3eb94de 2026-10-23 feat(vendor): auto sell/buy/repair at vendors via NewRpg (#2949)
0ddd5bc 2026-10-22 fix(Locales): add spanish esMX translations for ai_playerbot_texts (#2941)
d9784f7 2026-10-22 feat(rpg): make the new-RPG target search distance configurable (#2930)
52178c7 2026-10-22 refactor(Raid/TBC): Lock encounter state and find bosses by entry for some multipliers (#2943)
6f18161 2026-10-22 fix: Remove STRATEGY_TYPE_HEAL from offheal paladin strategy (#2973)
e423622 2026-10-22 fix(loot): client-parity gameobject interaction and loot selection (#2886)
eff7e47 2026-10-22 feat(rpg): track detailed quest statistics and dump them as JSON (#2919)
ef208b8 2026-10-22 feat(command): add .playerbots exec and .playerbots inspect (#2920)
0875218 2026-10-22 Fix(config): Invalid ratio and population values guards (#2957)
aa5b17a 2026-10-22 fix(loot): improve loot selection, approach and opening (#2915)
1c6cf8f 2026-10-22 fix(reaction): engage own attacker without the attackers cache (#2918)
1181b61 2026-10-22 feat(talents): opt-in talent spending for player-controlled bots (#2897)
a1d2b36 2026-10-22 (feat) WSG Tactics (#2893)
60cc3f3 2026-10-22 feat(stats): value more aura/effect/enchant types and honor level scaling (#2868)
94b03d9 2026-10-22 feat(quest): use quest-starting items to start quests (#2782)
d829386 2026-10-20 feat(Text): Support module-registered locales in bot texts and names (#2961)
ab2346d 2026-10-19 refactor(Db): Override CreateAsyncConnection for async connections (#2960)
68f1e79 2026-10-16 Fix Arcane Blast inheritance and delete unused trigger (#2938)
f7f2bef 2026-10-16 fix(RandomBot): Fix a data race and filters in zone concentration (#2936)
5cf4908 2026-10-16 fix(BG): Synchronize strategy map access (#2935)
fe1733a 2026-10-16 Move shared Rogue strategies to GenericRogueStrategy (#2933)
b035e16 2026-10-16 Fix min random /roll from 0 up to 1. (#2927)
e3bac98 2026-10-16 fix(Raid/TBC): encounter fixes across eight bosses + strategy wiring cleanup (#2926)
55e0c6f 2026-10-16 fix(Bot): Gear under the gear score limit instead of grey and white (#2924)
ff339f5 2026-10-16 fix(Bot/Factory): Remove obsolete ammo before restocking (#2909)
766ff73 2026-10-16 fix(text): replace longer placeholders first (#2887)
4a30da4 2026-10-16 Fix bot arena teams mixing level brackets: members must be in the captain's arena bracket (#2862)
c12e5f0 2026-10-12 fix(Locales): add spanish esES translations for ai_playerbot_texts (#2900)
0d53076 2026-10-12 Extend target exclusions to RTI and AoE (#2912)
c0b7a50 2026-10-12 fix(Bot): Honour LimitTalentsExpansion in "talents spec" and "apply" (#2913)
a564e39 2026-10-12 fix(Bot): Cap start-zone graveyards by bot level (#2882)
cacd365 2026-10-12 Rewrite Serpentshrine Cavern Strategies (#2892)
c8bc97c 2026-10-12 feat(CORE/LFG): Add expansion cap for random bots (#2881)
a93a56d 2026-10-12 fix(Bot): Allow non-GM players to command random bots in battlegrounds (#2879)
2843645 2026-10-12 feat(Core/Playerbots): add RPG_DO_GATHER gathering status (#2539)
b3a6cdd 2026-10-07 Minor config updates (#2905)
ed54b45 2026-10-06 style(Bot): Rename config members, call PlayerbotAI statics  (#2854)
cf1a2a2 2026-10-05 perf(ai): resolve creature spawn ids from memory instead of the world DB (#2896)
1e72d5f 2026-10-05 fix(Item) Have Heirloom Items scale with level.  (#2821)
7fa0623 2026-10-05 feat Add ReactionEngine (#2800)
9812a12 2026-10-05 Standardize usage of PlayerbotAI* botAI (#2846)
c2f4819 2026-10-05 Fix battleground bots ignoring enemy players as attackers, and related PvP checks (#2855)
81c0516 2026-10-05 fix(loot): Support alternative gameobject locks (#2807)
d5835ac 2026-10-05 Add-locale-aware-guild-and-arena-team-names-for-random-bots-V2 (#2088)
2bd0f91 2026-10-05 Clean up fleeing v1 (#2825)
25b1630 2026-10-05 Align Class Strategy Names + Separate Holy Dps from Disc (#2836)
552069b 2026-10-05 Fix druid tree form spam from blanketing/healer dps strategies (#2845)
cb9b84f 2026-10-05 Fix AV Alliance-only emergency trigger and random-BG strategy rolls (#2859)
9956db5 2026-10-05 Fix EotS flag carriers skipping Fel Reaver and bots turning back at route junctions (#2860)
0bc9f7f 2026-10-05 Fix WSG defender strategy, carrier support and spread (#2857)
f19e6a8 2026-10-05 fix(Bot): Use ChrRaces faction and name for custom races (#2875)
bf88be3 2026-10-05 fix(Bot): Gate bot mounts on Riding skill (#2884)
45112ef 2026-10-05 fix(Bot): Resolve chat command senders at dispatch (#2880)
971cddc 2026-10-05 fix: count characters in battlegrounds queues in their assigned brackets (#2850)
5dc162f 2026-10-05 fix(Bot): never read an Item after a call that can free it (#2811)
b0cd0ea 2026-10-01 Align with async modular database (#2830)
7a89238 2026-09-30 Update practices re comments for agent guidelines and coderabbit (#2864)
7a1d7a1 2026-09-28 chore(CodeRabbit): Flag multi-line and redundant code comments (#2852)
c1de318 2026-09-25 Clean up BwL & Kara fear strats (#2831)
3c5e1eb 2026-09-25 Fix/arena team assignment (#2823)
9e6a8a9 2026-09-25 feat(pmon): track relevance multipliers (#2737)
74c2138 2026-09-25 Bots can learn spell tomes on command (#2806)
d46a7ba 2026-09-25 Fix/selfbot cheat (#2824)
bee4826 2026-09-25 Fix/warning (#2840)
9e8ceed 2026-09-25 Use ms constant for times + CastTimeMultiplier fix (#2839)
4517bfc 2026-09-25 Fix bots being teleported out of battlegrounds after dying (#2834)
3b1b22b 2026-09-25 feat(Bot): Add AnnounceConsumableUse to silence eat/drink whispers (#2832)
7fcc0ff 2026-09-25 fix(lfg): drop dead packet parsing in AcceptInvitationAction (#2828)
9af1877 2026-09-25 fix(Bot): build the shared bot contexts once, not on every reload (#2812)
e2cf04c 2026-09-25 fix(addclass): pick a random eligible bot instead of the first one (#2796)
741814e 2026-09-25 BWL Boss Strategies: Broodlord, Black Drakes, and Nefarian (#2736)
ddf5488 2026-09-25 Fix/infinite gathering loop (#2638)
5824bc8 2026-09-25 Remove uneeded SQL and add prefix to custom sql to ensure proper ordering on creation.  (#2835)
97014ee 2026-09-25 Remove obsolete tables and statements (#2818)
1e5add8 2026-09-24 Change bot to headless, use default knockback.  New packet handler (#2792)
cc54f8f 2026-09-24  Replace fork-only core calls with upstream AzerothCore equivalents (#2820)
d8ac0d4 2026-09-24 Change Roll to a const from the getter (#2770)
56a0f38 2026-09-24 Remove unecesssary custom hooks. (#2765)
a7951db 2026-09-21 (Ci) remove no anon namespace rule (#2822)
e9cc38c 2026-09-18 Dungeon Clean-ups (#2803)
e36f730 2026-09-18 fix(pmon): measure every calculated value, not just the target pickers (#2738)
05473d6 2026-09-18 Bots score item by stats only and correctly value Feral weapons (#2790)
af07882 2026-09-18 Use core modular database functionality (#2793)
3f7b6ab 2026-09-18 fix: stop cyclic craft chains from overflowing the stack (#2777)
32a003e 2026-09-18 Limit gem socketing via maintenance to gems that do not exceed the equipment quality (#2795)
75d7356 2026-09-18 Rewrite Tempest Keep: The Eye Strategies (#2755)
d2aba0f 2026-09-18 Rewrite Hyjal Strategy (#2760)
463b527 2026-09-18 Update Magtheridon Strategy (#2791)
67abdbd 2026-09-18 Rename isLogingout to IsLoggingOut (#2788)
4710eb3 2026-09-18 Remove forward declarations that required core changes. (#2767)
619a06f 2026-09-12 Rewrite Zul'Aman Strategy (#2762)
3a8a6e4 2026-09-12 Gruul Bug Fixes & Improvements (#2751)
2c1a704 2026-09-12 Align Rogue strategy names with specs (#2766)
a224093 2026-09-11 Rewrite Vigilance action and trigger to target dps and change inheritance (#2771)
075242f 2026-09-05 [CI/CD] promote warnings to errors. (#2557)
ce244c3 2026-09-04 fix(lfg): count a selfbot as a player in an all bot LFG check (#2743)
dd369c4 2026-09-04 Create GenericRogueStrategy class & refresh poisons in combat (#2750)
b99419c 2026-09-04 Rename "WarrirorAoeStrategy" (#2749)
1e064b4 2026-09-04 Priests cast Fear Ward on the MT (#2748)
e64f750 2026-09-04 "wipe" shouldn't try to kill ghosts (#2742)
9f13694 2026-09-04 Guard MoveFarTo against issuing a ground move mid-flight (#2710)
5b71503 2026-09-04 Fixes/modifications to AttackersValue::IsPossibleTarget() (#2708)
f119bf4 2026-09-04 fix(bots): skip creature templates with no world spawn when picking pets (#2706)
9ed41a8 2026-09-04 Edits to Auchindoun dungeon strategies (#2702)
9daa24f 2026-09-04 Allow selfbots to be assigned as leader (#2699)
22b1551 2026-09-04 Replace some calls to fork-specific functions with core equivalents (#2692)
c1fed46 2026-09-04 Fix deleteRandomBotGuilds to match deleteRandomBotArenaTeams behaviour (#2691)
44afe23 2026-09-04 Sell normal quality equipment (#2679)
1fea462 2026-09-04 Fix disabled brackets, arenas, and other guards for Level Brackets (#2667)
8c000df 2026-09-04 feat(mgt): add the tbc-mgt strategy for Magisters' Terrace (#2663)
6dc5148 2026-09-04 fix(rpg): fill shared npc-flag lists at static init (#2619)
02207b5 2026-09-04 Playerbots learning all professions instead of only two primary professions  #2614 (#2615)
164335f 2026-09-04 feat: concentrate random bots in players' current zone (opt-in) (#2531)
8cc9024 2026-09-04 Battleground warning and correctness fix.  (#2741)
a1252c6 2026-08-29 Fix one way nodes, and cross map taxis.  (#2668)
917a22b 2026-08-29 Update code-style check and east-const (#2704)
081157b 2026-08-29 Rework Spell Interrupt Calls in Actions (#2680)
eec84bc 2026-08-28 feat(ub): add Underbog (tbc-ub) dungeon strategy for Hungarfen (#2604)
67387cd 2026-08-28 feat(rogue): use riposte in the combat dps rotation (#2616)
8a98b54 2026-08-28 Rename assistant role parameter (#2700)
134c709 2026-08-28 Last holdout files to be updated from GNU AGPLv3 to GNU GPLv2 (#2693)
b5d14cd 2026-08-28 Fix Blade Flurry trigger and strategy (#2684)
2a417e1 2026-08-28 Delete mana tap references (#2682)
141465d 2026-08-28 Remove GenericAction and copy actions to AttackAction and PetsAction (#2678)
a773b8c 2026-08-28 Naxx: re-enable Heigan safety dance with a time-based fight clock (#2671)
cc57c9c 2026-08-28 fix(Naxx/Thaddius): treat feign-dead Stalagg and Feugen as down (#2669)
9f386de 2026-08-25 Large warnings cleanup (#2703)
00052de 2026-08-22 Fix selfbot trading and trade cancellations (#2651)
90d80ae 2026-08-22 BWL Bot Strategies: fire resistance for the remaining bosses (#2631)
43c96f3 2026-08-22 Rename, Move, and Modify RaidBossHelpers (#2658)
d9ee519 2026-08-22 fix(dungeons): stop the generic cc strategy from firing in 5-man dung… (#2648)
14a2cee 2026-08-22 Refactor Arena team creation (#2637)
163e13b 2026-08-22 MC Improvements (#2573)
7364cd9 2026-08-22 Force rebuff on ready check (#2571)
6fb0881 2026-08-15 fix(value): index creature_multispawn alternates and every dropper (#2626)
8e3c12b 2026-08-15 Let bots cast during Kael'thas's Gravity Lapse (#2639)
c6a7d10 2026-08-14 Fixed wait for attack combat state detection (#2650)
7453e2d 2026-08-14 Fix test-staging warnings 8/8/26 + minor formatting changes (#2647)
3285622 2026-08-14 fix(CORE/LFG): keep random bots in the dungeon queue (#2612)
5ad5bb0 2026-08-14 fix food/drink delay (#2607)
caa28a1 2026-08-14 fix: read COUNT(*) as uint64 to silence Field type warning (#2578)
```

## Config keys (.conf.dist)

Keys pinned: 886, candidate: 897

Raw: removed 882, added 893

Keys affected only by the AiPlayerbot to Playerbots prefix rename: 882
Every one of these must be renamed in the mounted conf, or it is silently ignored.

### Really removed (after the rename is factored out): 7
```
playerbots.conf.dist	Playerbots.EnablePeriodicOnlineOffline
playerbots.conf.dist	Playerbots.FleeingEnabled
playerbots.conf.dist	Playerbots.GuildFeedback
playerbots.conf.dist	Playerbots.MaxRandomBotInWorldTime
playerbots.conf.dist	Playerbots.MinRandomBotInWorldTime
playerbots.conf.dist	Playerbots.PeriodicOnlineOfflineRatio
playerbots.conf.dist	Playerbots.PermanentlyInWorldTime
```
### Really added (after the rename is factored out): 18
```
playerbots.conf.dist	Playerbots.AddClassRandomCharacter
playerbots.conf.dist	Playerbots.AllowBattlegroundCommands
playerbots.conf.dist	Playerbots.AnnounceConsumableUse
playerbots.conf.dist	Playerbots.AutoPickTalentsForPlayerControlledBots
playerbots.conf.dist	Playerbots.BlessingRefreshThresholdSeconds
playerbots.conf.dist	Playerbots.CollectDetailedQuestStats
playerbots.conf.dist	Playerbots.ForceRebuffMarginSecs
playerbots.conf.dist	Playerbots.ForceRebuffOnReadyCheck
playerbots.conf.dist	Playerbots.ProbTeleToQuestGivers
playerbots.conf.dist	Playerbots.RandomBotConcentrateInPlayerZone
playerbots.conf.dist	Playerbots.RandomBotCountMaxTime
playerbots.conf.dist	Playerbots.RandomBotCountMinTime
playerbots.conf.dist	Playerbots.RandomBotCountMode
playerbots.conf.dist	Playerbots.RandomBotJoinLfgOutleveledExpansion
playerbots.conf.dist	Playerbots.RandomBotReactStrategies
playerbots.conf.dist	Playerbots.ReactStrategies
playerbots.conf.dist	Playerbots.RpgStatusProbWeight.DoGather
playerbots.conf.dist	Playerbots.RpgTargetSearchDistance
```

### Removed keys that ashenvale's config snapshot actually sets

server-config/ is empty, cross-check skipped. Copy the confs in (SETUP.md step 3) and rerun.

## Database files added (A) or modified (M). Added update files are one-way migrations; whether a modified base file is re-applied to an existing DB is not verified

```
A	data/sql/characters/updates/2026_09_24_00_playerbots_arena_team_names_add_locale_columns.sql
A	data/sql/characters/updates/2026_09_24_01_playerbots_guild_names_add_locale_columns.sql
A	data/sql/characters/updates/2026_09_24_02_playerbots_translated_french_arena_team_names.sql
A	data/sql/characters/updates/2026_09_24_03_playerbots_translated_french_guilds_name.sql
A	data/sql/playerbots/updates/2026_09_13_00_ai_playerbot_target_requester_text.sql
A	data/sql/playerbots/updates/2026_09_21_00_playerbots_speech.sql
A	data/sql/playerbots/updates/2026_10_04_00_ai_playerbot_spanish_es-ES_texts.sql
A	data/sql/playerbots/updates/2026_10_05_00_ai_playerbot_gameobject_texts.sql
A	data/sql/playerbots/updates/2026_10_05_01_ai_playerbot_rpg_gather_texts.sql
A	data/sql/playerbots/updates/2026_10_06_00_ai_playerbot_craft_link_texts.sql
A	data/sql/playerbots/updates/2026_10_16_00_ai_playerbot_spanish_es-MX_texts.sql
A	data/sql/playerbots/updates/2026_10_22_00_ai_playerbot_calc_breakdown_text.sql
A	data/sql/playerbots/updates/2026_10_27_00_ai_playerbot_class_role_texts.sql
A	data/sql/playerbots/updates/2026_10_29_00_ai_playerbot_black_temple_texts.sql
```

## Changed files, summary

```
 974 files changed, 76148 insertions(+), 32338 deletions(-)
```

## Not covered by this script (judge by hand, see docs/UPDATE-EVALUATION.md)

- Whether the other pinned modules still compile against the candidate
- Behaviour changes inside code with the same config keys
- Whether the server's mounted confs use any removed key
