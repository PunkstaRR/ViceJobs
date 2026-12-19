# Changelog

## 0.7.4.2 (in progress, needs testing in game)

- **New page: VIP transfers** (ViceMenu > Lua mods > ViceJobs > VIP transfers), first step towards VIP transfer jobs. It lets you capture helipads for them: **Save helipad here** (where you stand, 15 m apart at least), **Remove last saved helipad** and **Export helipads** (lines for `vip_helipads.txt`, written to ViceHook.log and `vip_helipads_export.txt`). VIP helipads are kept in their own list (`vippad=` in the save, `vip_helipads.txt` shipped, empty for now), so hospital jobs never land on them. No VIP missions yet.
- **Air ambulance: earlier set-up (x1.5 here too).** An accident scene (patient, ambulance, police) is set up from 675 m out (was 450 m) and its room-to-land check starts at 975 m (was 650 m). The hospital staff at a drop-off are made when you are 450 m from the pad (was 60 m), standing; one that falls through unloaded ground is put back and held until you are within 150 m. A VIP is met the same way by one host in smart clothes on the destination pad; the VIP and the host walk 20 m away together, banner "VIP greeted".
- **47 VIP helipads, named where possible; at least 1 mile between the two pads of a transfer.** The list now holds the 47 pads you captured. 26 of them are named after the nearest place in Kerosene's location list (positions by gtadb.org, CC BY 4.0, community-placed and approximate) within 100 m, as `Place (VIP n)`; the rest stay `VIP helipad n` until checked. A VIP transfer now needs the pickup and the drop-off to be at least one mile (1609 m) apart (was 600 m); a blocked pad is replaced by another that keeps that distance.
- **Longer reach (x1.5).** Passengers are made when you are 450 m from the pad (was 300 m). Parked helicopters are looked for from 1.5 km (the pad checked 2-3 times a second), the centre of the pad is probed from 1350 m and the whole pad from 525 m (was 900 / 350 m).
- **13 more VIP helipads** (35 in all, including island and Keys pads far to the south-west).
- **Passengers wait on the pad before you land.** The VIP (and the doctor or ICU patient of a transfer) is made on the pad when you are 450 m away, standing on the side you approach from, and is **not frozen** (a ped held still and then released was seen to move); they walk to the helicopter once it lands. If the ground under them was not loaded and they fall, they are put back on the pad and held until you are within 150 m. If the pad has to be swapped for another, the waiting passenger is sent away and a new one waits at the new pad. If the ped cannot be made early, it comes out beside the helicopter as before.
- **Parked helicopters are removed from further away.** Near a pad on duty the pad is now looked at four times a second within 1 km (was once a second), and the centre of the pad is probed from up to 900 m (was 350 m), the whole pad within 350 m. A vehicle the game loads in on the pad is taken out as soon as it can be seen, which should stop one vanishing in front of you. (The game only creates it when the area streams in, so it cannot be removed before that.)
- **VIP banner.** Starting jobs in a Volatus says "VIP TRANSFERS ON" (was "AIR AMBULANCE JOBS ON"); the menu status says VIP transfer.
- **New job: VIP transfer (the Volatus).** Honk (raise the landing gear) in a **Volatus**: dispatch sends you to one of your VIP helipads, where a VIP in smart clothes (the game's wealthy-resident and executive models) waits; they walk to the helicopter and board, and you fly them to another VIP helipad at least 600 m away before the time limit (1.5 x the estimated flight + 60 s). They get out and walk off; no paramedics or hospital staff are involved. Pay is the air ambulance formula (distance, speed, care of the helicopter and a calm flight, x1.5 for a flawless one) times 2 (`DATA.vipPay`). The Swift and other helicopters still fly air ambulance jobs; the Volatus never does. Needs at least two VIP helipads. A VIP pad that is occupied and cannot be cleared is blocked and the job moves to another VIP pad. The police ignore you for the whole job (no stars).
- **Teleport waits 3 s on a clear pad (both teleports).** Pads 14, 18 and 19 showed the new helicopter appearing while the old one was still there. The pad is now swept for 3 seconds after the ground has loaded, and the helicopter is made only if it is still clear after that (otherwise the pad is blocked and another is tried, as before). Applies to Air ambulance > Teleport to a helipad and VIP transfers > Spawn on a helipad.
- **VIP transfers > Spawn on a helipad.** Picks one of your VIP helipads at random (not the one used last), waits for the ground to load, clears the pad exactly as the air ambulance teleport does (parked vehicles removed, density and spawn points off, a pad that cannot be cleared is blocked for 20 minutes and another is tried), then puts you in a **Volatus** on it. The Volatus keeps the game's own paint.
- **35 VIP helipads shipped** in `vip_helipads.txt` (the list you captured, 22 first, 13 more later; named "VIP helipad 1" to "VIP helipad 22" until we name the buildings).
- **No police stars on a VIP mission:** the "vip" job kind is on the same police-ignore list as the ambulance, tow and air ambulance jobs (no wanted level, police and everyone ignore the player), ready for when the missions land.

## 0.7.4.1 (unreleased, needs testing in game)

- **Features locked.** The Air ambulance page now holds only Spawn helicopter, Teleport to a helipad, Call type and Colour (plus the pay line). Removed from the menu: Scene from/up to, Pay multiplier, Helipad landing radius, Helipad report and Use this car as police car. The values keep their defaults (scenes anywhere on the map, 20 m landing radius, x1 pay); a PAD REPORT is still written to the log when a pad is given up on.

- **New job: air ambulance (helicopter).** Honk in a helicopter: dispatch sends you to a scene up to 6 miles away (highways and open ground included, unlike the ground ambulance). You fly. Land within 45 m of the scene (under 2.5 m above the ground and nearly still; hovering does not count), the patient comes out beside the helicopter and climbs in, then land at the nearest hospital or at a helipad you saved. Pay $150-600 by distance, speed and care, x1.5 for a patient delivered at 100%, nothing at 35 % damage. Police ignore you during the job.
- **Air ambulance text:** in a helicopter the same start button (N / L3) is called "raise landing gear" in the notices; the other jobs still say horn.
- **Swift colours built in:** `heli_colours.txt` ships the white, yellow and dark blue Swift part lists.
- **New: Doctor transfer.** A specialist surgeon waits at a random hospital helipad: land on the pad, they walk to the helicopter and board; fly them to another hospital with a helipad before the time limit. There they get out and the hospital team takes over, as at an accident. Menu: Air ambulance > Call type forces Any / Accident / Critical accident / ICU transfer / Doctor transfer (doctor transfers are 20 % of calls by default).
- **Helipads shipped:** `helipads.txt` now holds the four hospital helipads (Vice City Hospital, Adams-Olsen Medical Center, St. Vitus Medical Center, and \"Helipad 5\"). With pads known, a pad is always the drop-off for accident calls, and ICU and donor transfers run between any two pads.
- **Crew at transfers:** at a transfer pickup the paramedics now get out to meet the patient (or the doctor) and walk back with them, as at an accident. If a scene is not set up when you land, it is set up at once, and the log says so.
- **Needs ViceHook 0.20.0 or newer.** `manifest.ini` now says `min_vicehook = 0.20.0` and `min_api = 2` (ViceHook then refuses to load the mod on an older one and says why); the README requirements and the installer say the same. The pad clearing, the shape tests and the vehicle list all depend on `vh.buffer`, which an older ViceMenu lacks.
- **Donor transfer is now Doctor transfer.** A specialist surgeon waits at one hospital helipad and is flown to another for an operation, against the clock. The bag is gone (menu entries, tuning, model choice, save lines): the surgeon is a lab-coat or hospital-staff model and nobody is called a nurse in this mission. Texts: "Doctor on board", "Doctor handed over", "The doctor did not arrive in time", "The doctor was hurt and could not operate". Menu: Call type > Doctor transfer. An older save's bag lines are ignored.
- **Found from your second log (18:29-18:32): this ViceMenu has no `vh.buffer`.** Every `shape tests failed (... field 'buffer')` and `the bag's size could not be read` line is that, and it also means the nearby-vehicle list, the probes and the game's own delete have never run in your game (`0 vehicles listed` was not "none there", it was "no list"). The mod now writes at load which ViceHook version and Lua API it got, whether `vh.buffer` / `vh.mem_read` exist, and every name `vh` offers (`ViceJobs: ViceHook ...`, `ViceJobs: vh has: ...`), says so on screen when a mission starts, and falls back to the only things that work without it: the game's own occupied check (small radius, your vehicle ignored) and `CLEAR_AREA` (a different flags value on each try, from 60 m out), then block and divert as before. Removing a parked helicopter needs `vh.buffer` (ViceHook 0.12 or newer).
- **Fixes from your log (18:08-18:12).** (1) The shape tests were off (`shape tests: false`): the probe was started with no entity to ignore; it now ignores the player's ped as the game's scripts do, errors are logged, and one failure is retried after 30 s instead of switching probes off for good. This also restores the landing-room and building checks. (2) `IS_POSITION_OCCUPIED` reported a far wider area than asked (your own helicopter 190 m away, a nurse 150 m away counted), so the pad rule now goes by what the nearby list and the probes actually see on the pad; the game's call is only a fallback with a small radius. (3) A pad was given up on after 6 s while you were still 250-480 m away, too far for the list or probes to reach it; tries now count only within 400 m. (4) The Helipad report lists `IS_POSITION_OCCUPIED` at 2, 5, 12, 30 and 100 m and what the last sweep saw. (5) The bag's size could not be read (`size unknown`); the reason is now logged. (6) The preview bag is re-checked like the real one.
- **Pads are prepared when a mission is accepted.** For a mission with a helipad pickup or drop-off, the game's parked-vehicle spawn points around the pad are switched off and the area is cleared the moment the mission starts, and the pad is guarded from 2.5 km out, so anything on it is removed the moment its area loads. A pad that cannot be cleared is blocked for twenty minutes, and the log gets a full `PAD REPORT` without anyone asking. (A vehicle that is not loaded yet cannot be deleted from afar; the spawn points off and the early guard are what is possible.)
- **Strict helipad rule.** A pad is used only when nothing is on it, asked of the game itself (`IS_POSITION_OCCUPIED`), not from a list. Near a pad on duty (and after a teleport) the game's parked-vehicle density and its vehicle generators around the pad are switched off, vehicles are removed (mission-entity delete, probes, hide), and `CLEAR_AREA` is tried. A pad that stays occupied is blocked for twenty minutes: no job picks it, the teleport skips it (or moves to another pad), and a job already on its way is diverted to another pad with a banner.
- **Helipad report** (Air ambulance page): writes to the log what the game says about the nearest pad (occupied, listed vehicles, population type, mission-entity flag) so a stubborn helicopter can be identified.
- **Scene check:** three seconds after a scene is set up the vehicles are counted (`scene check: N of M`); if none exist the scene is set up again once.
- **docs/REQUIREMENTS.md** lists every reported requirement with the test that guards it; `tools/check_requirements.lua` checks they exist.
- **Accident scenes: police and ambulance back.** If the roof and tree checks reject every spot at a scene, the vehicles are placed again with only the interior check (the log says `trying again without the roof and tree checks`). A scene staged while the plugin was not answering is now retried instead of left empty.
- **Removed:** Save helipad here, Remove last saved helipad, Export helipads and the helipad count line. The pads come from `helipads.txt` only.
- **Pad clearing, round 3:** while you are on air ambulance duty (or just after a teleport) within 700 m of a known helipad, the game's parked-vehicle density is set to zero every frame, so nothing new is parked on the pad. The pad is swept from 700 m out (shape-test probes from 350 m), and any vehicle that survives the delete is hidden, made non-solid and moved 150 m below the pad. Log lines start `ViceJobs: pad`.
- **Helipads kept clear:** any helicopter within 40 m, or any other vehicle within 25 m, of a known helipad is removed whenever you fly near it on air ambulance duty, and for a minute after a teleport. The entity is made a mission entity and deleted with the game's own delete first (the plugin's delete alone could not remove the game's parked helicopters), then through the plugin.
- **New: Teleport to a helipad.** Menu: Air ambulance > Teleport to a helipad puts you in a new Swift on one of the known hospital helipads (a different one each time; helicopters on the pad are removed). Take off and raise the landing gear for a job.
- **Air calls from the whole map by default.** The scene range is now 0.5 miles to "Whole map" (40 miles); you can still narrow it in the menu. A save from an earlier build gets the new default once.
- **Bug fixes (crew, staff, scene, destinations).**
  - The helicopter crew, on board and at the scene, are always paramedics (the EMT models only; the medicalstaff models are nurses). The hospital team on the pad are nurses, one time in four a paramedic.
  - Boarding order: the crew walk back beside the patient; EMT 1 (rear left) opens the patient's door and gets in, the patient climbs in, EMT 2 shuts the door and takes the front passenger seat. A crew member checks his seat is free first; if it is taken he is given another free passenger seat, never the pilot's (and stays out if there is none).
  - Landing room: every scene is tested on the way in (from 650 m, before anything is spawned) for a flat, open disc of 25 m radius within the landing radius, and the incident itself must not be in a building, under a roof or a bridge, or in a tree. A scene that fails is replaced by another one (after four replacements the last stays) and remembered as bad for the session; the log says what was found (`room to land at ...` / `scene at ... rejected: ...`). Where the game's shape tests give no answer, the scene is accepted as before. Vehicles and people at a scene are never placed in a building or under a roof.
  - The "Police and paramedics on scene" banner is shorter so it stays inside its box.
  - Destinations: a scene's hospital is drawn from every helipad within 8 km of the nearest one (nearer more often), never one of the last two used.
  - Helipad at the destination: any helicopter within 40 m, or any other vehicle within 14 m, of the pad is removed as you approach; the log lists what the sweep sees.
  - Scene vehicles that hang in the air or lie tilted after the ground has loaded are put on the ground, or removed (the log says so).
  - The ambulance at a scene always has its livery: `ambulance` one of its two tested liveries, `ambulance2` its preset FA358EC9 (it was plain white). Presets on the ambulance and police cars are tried three times.
  - The destination pad varies: one of the pads within 4 km of the nearest (nearer ones more often), never the one used last.
- **Scene layout.** On a road call the ambulance, two police cars and a staggered pair of police cars on each approach stand at least 6 m apart (a lane apart across the road). Each spot is checked against the road (a spot that is off the road moves towards the lane or the vehicle stays out). Everything is frozen where it was put and released onto the ground when you are within 150 m, so nothing sits on unloaded ground. A spot without a known ground height is only staged from 220 m. An officer stands by each police car (pair) and two paramedics by the ambulance.
- **Hospital staff on a roof pad.** They are placed at the pad's own height (the old code used the ground under the roof, which put them in the street); a failed spawn is retried every 3 s (8 times) instead of being given up for the whole job, and the log says which models were refused.
- **Patient first.** The patient climbs into a rear seat (not a paramedic's) before the crew are sent in, and the crew's doors stay open until everybody is aboard.
- **Pad cleared.** A helicopter parked on the pad you are flying to is deleted (with its pilot) while you are within 400 m; the log says `removed a ... parked on the pad`.
- **Crew through the doors.** The paramedics climb back in with TASK_ENTER_VEHICLE into their own seats, with their door opened (never the pilot's door). One who heads for the pilot's door for 2.5 s, or who is too slow, is put into his seat and the log says why.
- **Handover escort.** At the hospital the paramedics walk beside the patient to the waiting nurses; then a nurse each side walks the patient down towards the entrance while the paramedics go back to the helicopter.
- **Swift only.** Spawn helicopter spawns the Swift; the Maverick and the model choice are gone.
- **Forced colours.** Colour: Any colour (default), White, Yellow, Dark blue or Game's own. Only the three Swift colours shipped in `heli_colours.txt` are ever used; if the file has none, the game's own colour stays and you are told.
- **Paramedics no longer fight for the driver's seat:** they walk back and are put into their own seats (no more TASK_ENTER_VEHICLE).
- **Road block on road calls:** a pair of police cars on each approach, angled across the road, as well as the two at the scene.
- **Air ambulance page** (ViceMenu > Lua mods > ViceJobs): scene distance range, pay multiplier, **Spawn helicopter** (the Swift), **Colour**, helipad landing radius, "Use this car as police car". The set-up entries (save colours, mark a helicopter, save a helipad or landing zone) are gone; helipads and landing zones in an older save still load.
- **Land on the helipad.** The drop-off is a helipad (built in from `mod/helipads.txt`, or from an older save) whenever one is within 1.5 km of the nearest hospital entrance; you must land within 20 m of it. Otherwise it is the hospital entrance as before. Helicopters parked on the destination pad (also the pickup pad of a transfer) are deleted while you approach, by the plugin.
- **Real model names** from the game's vehicle table: maverick, supervolito, swift, polmav, volatus (no "frogger"). Police at a scene are the Lowline with its police preset (tested by Kerosene), officers from Kerosene's ped list.
- **Open ground first.** Scenes come from your saved landing zones, highways learned while driving (roads faster than 86 km/h), open yards from freight.txt (farms, quarries, building sites, ports), then any road or place. Highway calls have wrecked cars.
- **Ground crew on scene.** When you are ~450 m away (needs the plugin) an ambulance and two police cars stand at the scene with hazard lights, and paramedics or officers if ViceMenu knows such ped models. The patient waits at the incident and walks to the landed helicopter. Without the plugin nothing is spawned and the patient comes out beside the helicopter.
- Helicopters are found by model name (maverick, polmav, frogger, swift, supervolito: guessed from GTA V, not checked in GTA VI), because ViceHook's native database has no helicopter test.
- **Traffic hold.** On a road call, traffic near the scene is halted (every 0.4 s, cars within 220 m, from the game's own nearby list read with `vh.mem_read`; needs ViceHook 0.12) and ambient traffic thinned until you take off with the patient and are 160 m away. Two police cars stand at the scene (the far-off cars across the road spawned badly and are gone). `GET_CLOSEST_VEHICLE` is never used: it crashes this game build (0xC0000005).
- **Lights on the responders:** engine, headlights and hazards on; the siren natives are tried too, but this game build has no native that switches a siren or light bar on (it runs from the horn), so the roof lights may stay off. ViceHook.log says `scene car ... siren=` per car so we can see what worked.
- **Paramedics fly with you** (needs the plugin): one or two (EMT ped models from Kerosene's list) sit in the helicopter from dispatch, get out when you land at the scene, walk to the patient, treat them for a few seconds, and come back and climb in with them. They are put into their seats if you lift off without them.
- **More variety.** Critical calls (x1.4 pay, the patient loses condition sooner), intensive-care transfers between hospitals (x1.1) and donor-organ runs against the clock (box instead of a patient, x1.3, fail when late). Mix 55 / 20 / 15 / 10 %.
- **No trespass on the hospital roof (attempt).** Police and wanted-level protection now also covers a helicopter within 350 m of a hospital or 250 m of a helipad, and for 90 s after an air job. If the game's trespass is a separate system this may not stop it; tell us what the message says.
- **Hospital staff meet the patient.** Two staff wait beside the pad (spawned once you are over it, so the roof is loaded). After landing the paramedics get out, walk the patient to them, hand over, the staff take the patient inside, and the paramedics climb back into the helicopter before the pay. The paramedics stay on board for your next job. Needs the plugin.
- **Scenes are never at a hospital** (700 m from any entrance, 400 m from any pad), and **transfers / organ runs only run between hospitals that have a helipad** (saved or built in).
- **Helipad landing radius** setting (20 / 30 / 45 m), for a pad with a parked helicopter on it. Parked helicopters cannot be removed: finding them needs GET_CLOSEST_VEHICLE, which crashes this game build.
- Call texts shortened to fit the banner; the patient-on-board text says "Fly to" in a helicopter.
- **Hospital staff** come out when the helicopter is within 60 m of the pad (was 40) and up to 40 m high; if the game gives no height the pad's height is used, and `ViceHook.log` says why nobody is waiting (`staff: not spawned: ...`).
- **Paramedics on a long walk**: the time they get to reach the patient, treat them and walk back, and the patient's time to board, now grow with the distance (up to 60 m); they hurry (jog) when it is more than 20 m. The log says `paramedics go to the patient, N m`, or why they stay aboard.
- **Landing within 60 m of the scene** (was 45 m) counts as landed; the patient has 40 s to walk to the helicopter before being seated.
- **Flashing lights on the responders** (needs ViceHook 0.14.0 or newer): the ambulance and police cars at a scene get their emergency lights switched on with the siren muted, using the game's siren native (`1B9107B9A2DDFF65`, the one ViceMenu 0.14's Siren stages use). The earlier hazard-light attempt is gone.
- **Siren experiment** (menu toggle, off): at a scene it tries the four siren parts, the no-driver siren natives, a driver in the seat and 40 vehicle actions on a police car, and logs `siren probe: after ...: siren=` for each, to find what (if anything) switches the lights on.
- New text is English only for now (the other languages fall back to English until translated).
- Internal: the Lua main chunk was at its limit of 200 locals, so the air ambulance lives in one `Heli` table, and `HOSPITAL_MAX_DISTANCE` moved to `DATA.hospitalMax`.

## 0.7.2

- Fixed: after "Reload Lua mods" during a game, banners, sounds and payouts' messages could stop until a restart
  (the plugin still waited for numbers from the session before). The plugin now notices when ViceJobs starts its
  numbers over.

## 0.7.1

- Fixed: after a long game session, the next one showed no banners and played no sounds (ViceJobs numbered its
  commands to the plugin from zero again, and the plugin skipped them as old). The numbers now go on.

## 0.7.0

- **Ambulance:** one or two injured people per call; with two, both limp to the ambulance, ride in the back and get
  out at the hospital (1.5x pay), and both get out when the job is cancelled. Only the back door opens (door 3).
  No idle witnesses. Calls never start inside a building: the road next to the place must be known.
- **Invisible to the police in an ambulance:** no wanted stars at all while you sit in one; normal again when you
  get out.
- **Medical points:** "Save drop-off here" away from the hospitals adds your own medical point (a clinic), where
  patients can be taken.
- **Tow truck:** save your own impound drop-off (3 m radius) at a police station. Versions fixed: the crane stays
  on every version. Armed owners: the same chance for every owner (menu), doubled at night, higher for expensive cars.
- **Jobs anywhere:** far from everything (an island, the countryside) dispatch sends you to the nearest job instead
  of "no calls". Islands and keys a road leads to (ones you have driven onto) are open for jobs; airports, military
  sites, prisons and islands with no road stay closed.
- Ambulance spawn: two liveries (the repeats and the fire rescue one are gone). Taxi spawn: Minivan and Vivanite
  (the game has no working taxi body for the Stanier); real Stanier taxis in the city still count.
- Peds and scenes appear farther away, before you can see them.

## 0.5.5

- **New job: tow truck (repossession).** Honk in a tow truck: dispatch sends you to a parked car up to 5 miles away
  (roadside, car parks, petrol stations, shops, driveways), a random ordinary car. Hook it up and tow it to the nearest
  police impound lot. Pay by the distance towed and the car's damage: up to $300 undamaged, nothing at 80 %. Sometimes
  the owner is there and fights for the car. The police ignore you during the job.
- **No-go zones** for every job: islands and keys, airports and airfields, military sites and prisons
  (`mod/nogo.txt`, made from the map data).
- **Ambulance:** every call has a scene next to the patient (wrecked cars after a crash, the car that hit a
  pedestrian, a fallen motorbike, frightened witnesses after a shooting, the passer-by who called); the patient limps;
  they walk to the open rear doors and climb in at the back, and get out there at the hospital. Pay lowered to
  $80-250 (x2 at 100 %).
- **Taxi settings page:** customer distance and fare length ranges, a pay multiplier (0.1x-10x), fares in any
  ordinary car, and spawning a taxi with its TAXI sign.
- Separate Ambulance, Taxi and Tow truck pages, each with its distance range, a pay multiplier (0.1x-10x) and a
  spawn button. The tow truck is the '80 Interstate Yankee with its tow hook and crane (the game's Towing part);
  only that version counts for tow jobs.
- Road accidents (crash, hit, motorbike) happen on the road itself: the second car is driven into the first (real
  dents), both are wrecked (broken doors, burst tyres, smoke), the patient waits by the wreck and the other driver
  sits in their car or stands next to it.
- Shorter menu texts; long info lines wrap onto the next line so nothing runs out of the ViceMenu window.
- Vehicle versions: the Ambulance, Taxi and Tow truck pages choose which version a spawn uses (the game's presets:
  ambulance liveries, Stanier / Minivan taxis, the tow truck's versions); choosing one also changes the vehicle you
  sit in. Taxi spawns no longer get two roof signs.
- The ambulance opens only its back doors; Diagnostics has a door test. The patient limps (injury level, slow walk).
- Tow jobs only where the road is known; the car is parked at the curb next to the sidewalk the game gives (never in
  the lane). Tow truck versions without the plain truck and repeats. Taxi versions applied once the car is loaded.
- Car owners: a chance that the owner has a gun, the same for every owner, set on the Tow truck page (8 % in the
  day by default), twice as high at night and 1.5x for an expensive car.
- Versions keep the body: a version takes off the parts it does not list (the body too, so the Stanier taxi was
  only wheels); the mod puts them back and then the version's own parts again.
- Impound drop-off on the curb in front of the police station, 12 m radius.
- Taxi customer 0.1-0.6 miles by default. Menu lines stay one line each (cut to fit).
- All new text in the 13 languages.

## 0.4.0

- **13 languages**, the same as VODKA: English, Polski, Deutsch, Español, Français, Italiano, Português (Brasil),
  Русский, Türkçe, العربية, 한국어, 简体中文, 繁體中文. The language follows the VODKA launcher (otherwise Windows) and
  can be changed in Settings → Language. Translations live in `mod/lang_<code>.txt`.
- Sounds at half volume.
- The repository, README, installer (`Install ViceJobs.bat`) and code are in English. Releases include
  `SHA256SUMS.txt`.

## 0.3.4

- The customer stands on the sidewalk: the plugin asks the game for the nearest pavement (GET_SAFE_COORD_FOR_PED,
  pavement only). Without an answer the ped stands 1.5 m farther from the curb than before.
- The job-complete banner is 20% smaller and higher on the screen.
- On duty, fuel burns 5 times slower (plugin, using the fuel natives as Kerosene does).
- Taxi: customer 0.1-0.8 miles away, fare 1-7 miles (short ones much more often).
- After a job ends, the next one comes only after another honk.

## 0.3.3

- New radio sound when jobs are turned on.
- Wanted behind the wheel of a taxi: a standing notice that jobs are unavailable.

## 0.3.2 (2026-12-14)

- Every job has a new ped of a random model (different from the last one); the plugin deletes old ones far from the
  player.
- Taxi: customer 0.2-1 miles from the taxi; fare 2-10 miles, shorter ones more often.
- A sound when the customer gets in; after a job a "mission passed" style screen (full-width band, gold title, amount,
  flash).

## 0.3.1 (2026-12-14)

- Peds were invisible: the game creates them hidden (IS_ENTITY_VISIBLE: false). The mod now shows them
  (SET_ENTITY_VISIBLE) and checks every second that they stay visible.
- Highways: learned roads driven faster than 86 km/h are marked as highways (also points saved by older versions), so
  they are no longer pickups or fare destinations.

## 0.3.0 (2026-12-14)

- **Duty:** the horn in an ambulance or taxi turns jobs on (centre-screen banner); calls come by themselves after a
  few seconds. **Holding the horn for 3 s** cancels the job and ends the duty (no more Page Down).
- **Dispatch radio:** each call comes with a radio sound and a dispatch box at the top of the screen.
- **Peds:** random passers-by (no story characters). The patient and the customer wait at the target, by the road but
  off it, with the waypoint on them; they get in by themselves (the patient through the ambulance's rear doors), get
  out on arrival and walk to the hospital or building. More ViceHook.log entries when a ped does not appear.
- **Completion:** a "JOB COMPLETE" banner with the amount, a screen flash and a sound; ambulance: **x2 bonus** for a
  patient delivered at 100%. Every cancellation shows its reason.
- **No route messages** (the minimap is enough). A message only when the patient's condition changes (e.g. 100% → 85%).
- **Ambulance with sirens:** during a job the police ignore the player (like "Police ignore you").
- **Collisions:** the patient loses condition, the passenger screams or swears (game voices, through the game's
  speech function).
- **Taxi:** collisions lower the pay (at most to 30%, never to zero); customer at most 0.8 miles from the taxi;
  customer and destination never by a highway (roads learned above 86 km/h); destination at a building or the roadside.
  Any taxi colour, as long as it has the TAXI sign.
- Plugin 0.3.0 (banners, sounds, voice, horn): the fx.txt and input.txt files.

## 0.2.1 (2026-12-14)

- The ViceJobsBank plugin no longer touches game code during startup and loading: it waits until the character has
  been in the world (no faded screen, no character switch) for 20 s straight. Balances are read every 15 s instead of
  every 3 s. Version 0.2.0 read the balance from the first seconds of startup, which could crash the game (0x80000003)
  while loading.

## 0.2.0 (2026-12-13)

- **Earnings go into the game:** to BuckMe (the phone's banking app) or cash, chosen in the settings. A new plugin,
  `ViceJobsBank.asi`, does this (Kerosene's wallet ported to C, GTA VI 1.0.2.1 only). The mod passes it transfers
  through the `bank_*.txt` files; the plugin's journal makes sure none goes out twice. Transfers wait while the plugin
  is not running, and failed ones can be retried. Cash above $20,000 (the game's limit) goes to BuckMe.
- **GPS route:** a job sets the game's waypoint (`HUD::_SET_NEW_WAYPOINT_AT_COORD`) and the game plans the route. The
  waypoint goes after the job; the player's own point is left alone.
- **Real taxis only:** fares work in a Stanier G2 or Minivan (also Vivanite) with TAXI parts from the game files.
  Marking cars by hand and the "any car" option are gone.
- **Hospitals from game data:** St. Vitus (4 points) and Vice City Hospital from the 1.0.2.1 place table, Capri
  (approximate). 35 m radius (Capri 45 m, own drop-off 15 m). Calls only within 9 km of a hospital.
- The pink target marker is now an extra, off by default.
- Diagnostics: bank plugin status, $1 test transfer, retrying transfers, GPS route test, taxi parts.
- The installer also copies `ViceJobsBank.asi`. A 0.1.0 save is read (old taxi settings skipped).
- 48 offline tests; the real Lua host checks the GPS route, the payout and the taxi; the workflow builds the plugin.

## 0.1.0 (2026-12-13)

First version.

- Ambulance: a job after the horn (when not wanted), a scene up to ~5 min away, the patient gets in at the back,
  transport to the nearest of 9 hospitals, condition drops on hits, pay $200-500, no pay at 25% damage or more.
- Taxi: a nearby customer, stop within 5/7/10 m, boarding, a roadside destination 1-7 miles away, per-mile fare and
  tip.
- Map target marker, reminders with distance and direction, time limits, 45 s to get back into the vehicle,
  cancelling (Page Down).
- Earnings account, history, settings, diagnostics (vehicle, road, marker, passenger test, log report).
- Learning roads while driving (targets at the curb), snapping targets to the road if the game answers
  IS_POINT_ON_ROAD.
- Installer, a package for ViceHook's `install.bat -Mod`, offline tests (36 tests plus random-seed runs), a test in
  ViceMenu's real Lua host (ViceHook v0.9.0), a GitHub workflow that publishes releases.
