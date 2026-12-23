# Selindrile upstream

Branch `selindrile` holds a copy of https://github.com/Selindrile/GearSwap laid over stock Windower GearSwap.

## Current sync point

| Upstream commit | Commit date | Synced on |
|---|---|---|
| `c6e78e7d42a46fcb1a4cb577f8ab6299130a60b2` | 2026-10-27 | 2026-10-31 |

## How the initial copy was done (README steps 1–8)

- Every file tracked upstream was copied over ours, and upstream won on files both repos have. Only `README.md` actually changed; `libs/organizer-lib.lua` was identical.
- Files that only we have stayed as they were (core `*.lua`, `libs/Mote-*`, `libs/rev1/`, `beta_examples_and_information/`).
- **Upstream's `.gitignore` was NOT copied.** It ignores `*_Gear.lua`, `README.md`, the core files, and more.
- The old `data/Instructions.txt` was deleted (README step 5).
- `data/Vanar/Vanar_{Rdm,Blu,Thf}_Gear.lua` were copied from `data/Mytha/Mytha_{Rdm,Blu,Thf}_Gear.lua` and renamed.

## Local edits to upstream files

Re-apply these after copying in an upstream version of the file, unless upstream has made the same fix.

- `data/BLU.lua`: `'Orcish Counterstance'` → `'O. Counterstance'` in `blue_magic_maps.Buff` (Windower's resources name for spell 696).
- `data/BLU.lua`: `unbridled_ready()` is false under Amnesia or Impairment unless Unbridled Learning or Wisdom is already up, and `job_filter_precast` asks it instead of reading Unbridled Learning's recast itself, so an Unbridled spell under Amnesia is cancelled rather than sending the refused ability and re-sending the spell a second later, forever. Its "Unbridled Learning not active" abort also calls `add_tick_delay(2)`. Upstream re-sent the spell every frame during a buffup while Unbridled Learning couldn't be used.
- `data/DRK.lua`: in `job_post_midcast`, the Nether Void check reads `spell.english ~= 'Dread Spikes'`. Upstream's `not spell.english == 'Dread Spikes'` parses as `(not spell.english) == 'Dread Spikes'`, which is never true, so `sets.buff['Nether Void']` was never worn.
- `libs/Sel-Display.lua`: in `update_job_states`:
  - The two loop bodies are the local functions `append_bool` and `append_mode`, so the line can be built in a fixed order for every job: Auto Trust, Auto Buff, Offense and Weapons (each only if the job lists it), then Auto WS, then the job's booleans and its other modes in its `init_job_states` order. Upstream prints all the booleans, then all the modes, in the job's order.
  - Auto WS is `state.AutoWS`, the melee auto-ws mode from `data/User/User-Globals.lua`, drawn whenever it exists: `Auto WS: <choice>`, white at OFF and yellow otherwise. Upstream has no such mode.
  - Auto XP, `state.AutoXP` from the same file, follows Auto WS in yellow while it's on. Upstream has no such mode either.
  - The `Weapons` entry reads `Weapons: <weapon> (L)` (white) or `(U)` (light blue) from `state.UnlockWeapons`, so the line always shows the weapon lock state, with the `state.WeaponSets` name before the weapon when it isn't Default or None. Upstream prints "Unlocked" and the `WeaponSets` name before the label, and nothing when locked.
- `libs/Sel-Include.lua`: `state.MiniQueue` starts off. Upstream starts it on, and its hold for a press made too soon after an action or while moving delayed or lost casts.
- `libs/Sel-Utility.lua`: in `check_recast`, the two MiniQueue branches that held a job ability or spell with under 5 seconds of recast and sent it when ready are commented out. Such a press is now refused with "waiting on recast" like a longer recast, so a held press can't go off after the player has moved on to another action.
- `libs/Sel-Include.lua`, `libs/Sel-Utility.lua`: `can_dual_wield` is `nil` until `set_dual_wield` has looked, not upstream's `''`. An empty string is true in Lua, so a job without Dual Wield would count as having it until the first check.
- `libs/Sel-Utility.lua`: the 0x0AC handler runs `set_dual_wield` a second later, not at once, since the client hasn't applied the packet when the handler runs. `set_dual_wield` acts when the trait changes after its first look, as when a fight restricts the sub job. On losing it with dual wield weapons chosen (`weapon_set_dual_wields`: `DW` or `Dual` in the name, or a weapon in the sub) it runs `weapons initialize`; on getting it back, it puts the weapon set list and weapons back, unless Weapons was changed in between, and runs `weapons initialize` when the trait comes without having been lost first (as when blue magic gives it). Upstream only acts on the first look, so the weapon lock kept sending a sub weapon the game refused.
- `libs/Sel-Include.lua`: `get_melee_set` picks the engaged set through the local functions `engaged_bases` and `select_engaged_set`. When the combat form is the `state.Weapons` value, each offense and hybrid mode falls back from `sets.engaged[weapon]` to `sets.engaged.DW` (when the weapon set dual wields) and then to `sets.engaged`, a closer match to the modes winning over a more specific set. Upstream stays inside `sets.engaged[weapon]`, wearing its base set in any mode it has no set for.

## Pulling in later upstream commits

1. Fetch upstream, without adding a remote:
   ```bash
   git fetch https://github.com/Selindrile/GearSwap.git master
   ```
2. List what changed since the sync point:
   ```bash
   git diff --name-status <sync point> FETCH_HEAD
   ```
3. Save the changes as a patch outside the repo, leaving out `.gitignore`, and apply it three-way. Copying upstream's files over ours would lose the local edits, which reach more files than are listed above: the `AutoFoodMode`/`AutoTrustMode` lists also changed `libs/Sel-Include.lua` and every job file's `init_job_states`.
   ```bash
   git diff --full-index --binary <sync point> FETCH_HEAD -- . ':!.gitignore' > /var/tmp/claude/upstream.patch
   ```
   ```bash
   git apply --3way /var/tmp/claude/upstream.patch
   ```
4. If `data/Mytha/Mytha_{Rdm,Blu,Thf}_Gear.lua` changed, the `data/Vanar/` copies do not update themselves. Diff the Mytha change and port it into `Vanar_*_Gear.lua` by hand, so Vanar's own gear edits survive.
5. Check `git diff` for anything that overwrote a local edit, especially `README.md` and `libs/`.
6. Update the sync-point table above to the new upstream commit (`git log -1 --format='%H %cs' FETCH_HEAD`).
