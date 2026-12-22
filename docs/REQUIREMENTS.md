# Air ambulance: what must always hold

Every item is something reported from game. Each one names the test that guards it. `texlua tools/check_requirements.lua`
fails if a named test is missing, and `texlua tools/test.lua` must pass before any build. A change that touches one of
these areas is not finished until its tests are green and nothing here was removed.

| # | Requirement (as reported) | Guarded by (test title starts with) |
|---|---|---|
| 1 | Accident scenes have an ambulance, police cars and officers; the patient waits there | air ambulance: an ambulance and police are on scene |
| 2 | Scene vehicles are still placed where trees or roofs reject every spot; scenes are retried | air ambulance: where every spot is under trees or a roof |
| 3 | If the scene vehicles vanish, the scene is set up again once | scene check: when every scene vehicle is gone |
| 4 | Scenes need 25 m of flat open ground and are never in buildings | air ambulance: a scene is checked for room to land |
| 5 | A scene in a building is replaced | air ambulance: a scene inside a building is replaced |
| 6 | Crew are paramedics; EMT 1 opens the door, EMT 2 shuts it and sits in front, never the pilot's seat | air ambulance: the crew are always paramedics |
| 7 | At a transfer the crew get out to meet the patient or nurse | air ambulance: an ICU transfer: the crew get out |
| 8 | Doctor transfer: a surgeon boards at one pad and is handed over at another; no bag | air ambulance: doctor transfer: a surgeon boards |
| 9 | A doctor transfer carries a doctor (never called a nurse), with no prop | air ambulance: a doctor transfer carries a doctor |
| 10 | The mod needs ViceHook 0.20.0 or newer (manifest, README, installer) | release: the mod needs ViceHook 0.20.0 |
| 11 | Drop-off is always a hospital helipad when pads are known, varied, never the same twice | air ambulance: the destination varies between the helipads |
| 12 | No vehicle on a pad: the game's parked-vehicle density and generators are off near pads | pad rule: a pad the game says is occupied is cleared |
| 12b | Pads are prepared when the mission is accepted, before heading there | pad rule: a pad is prepared when the mission is accepted |
| 13 | A pad that stays occupied is blocked: never a destination, never a teleport target | pad rule: the teleport does not even choose a blocked pad |
| 14 | A job on its way to a blocked pad is diverted | pad rule: a job on its way to a pad that cannot be cleared |
| 15 | The teleport never puts you on an occupied pad | pad rule: the teleport never puts you on an occupied pad |
| 16 | Helicopters on a pad are removed (mission entity, delete, probes, hide) | air ambulance: a helicopter parked on a helipad is removed |
| 17 | Missions cover the whole map by default | air ambulance: helicopter missions default to the whole map |
| 18 | Banner text fits its box | air ambulance: call texts fit the banner |
| 19 | The Swift keeps its livery and colour | air ambulance: Spawn helicopter gives only the Swift |
| 20 | The Air ambulance page holds only Spawn helicopter, Teleport to a helipad, Call type, Colour and the accident-location entries; the helipad list comes from helipads.txt only | 0.7.4.1: the Air ambulance page holds only the core items and the accident locations |
| 21 | Traffic near the scene is held | air ambulance: traffic near the scene is held |
| 22 | Hospital staff wait on the pad and hand over | air ambulance: the hospital staff wait on the pad |
| 23 | VIP transfers page: Save helipad here, Remove last saved helipad and Export helipads capture VIP helipads in their own list, never used by hospital jobs | VIP transfers: Save helipad here keeps the pad in its own list, survives a restart, and hospital jobs never use it |
| 24 | The captured VIP helipads ship in vip_helipads.txt | VIP transfers: the captured VIP helipads ship in vip_helipads.txt |
| 25 | A VIP mission never raises police stars | VIP transfers: a VIP job is on the list of jobs the police ignore (no stars on a mission) |
| 26 | VIP transfers > Spawn on a helipad: a Volatus on a VIP pad, with the same strict pad rule as the air ambulance teleport | VIP transfers: Spawn on a helipad never uses an occupied VIP pad, and says so when none is known |
| 27 | A teleport sweeps the pad for 3 seconds before the helicopter is made | pad rule: the teleport sweeps the pad for 3 seconds before the helicopter appears |
| 28 | A job started in a Volatus is a VIP transfer between two VIP helipads, with no paramedics; a Swift never gets one | VIP transfer: honking in a Volatus gives a VIP job between two VIP helipads, with no paramedics |
| 29 | The VIP boards, is flown to the other VIP pad and is paid, with no police stars | VIP transfer: the VIP boards at the pad, is flown to the other pad and walks off; no stars, paid |
| 30 | A blocked VIP pad moves the job to another VIP pad, never a hospital pad | VIP transfer: the VIP pad of the job is blocked: the job moves to another VIP pad |
| 31 | The jobs banner in a Volatus says VIP transfers | VIP transfer: the banner when jobs start in a Volatus says VIP, not air ambulance |
| 32 | The passenger of a transfer waits on the pad before the helicopter lands | waiting passenger: the VIP is made on the pad from 450 m, held until the ground is seen, then put on it and let go |
| 33 | A vehicle on the pad is found by the probes from far out | pad rule: a helicopter that has just loaded in on the pad is found by the probes from 1200 m out, not only from 525 m |
| 34 | A VIP transfer is at least one mile from pickup pad to drop pad | VIP transfer: the two helipads of a transfer are at least one mile apart |
| 35 | Accident scenes are set up from 675 m out | air ambulance: an accident scene is set up from 675 m out (and the room check starts earlier), not before |
| 36 | Hospital staff and the VIP host wait on the drop pad from 450 m out | air ambulance: the hospital staff appear from 450 m out and say why not in the log before that |
| 37 | A VIP is greeted by a host on the destination pad | VIP transfer: a host waits on the destination pad from 450 m out, and greets the VIP; no hospital staff |

## When something is reported again

1. Add the missing case to the test for that row (or a new row) and make the test fail first.
2. Fix it. Run `texlua tools/test.lua`, `texlua tools/fuzz.lua 4` and `texlua tools/check_requirements.lua`.
3. In game, the log lines to send back start with `ViceLyfe:`; for pads the `ViceLyfe: pad` lines (the report is written automatically when a pad is given up on)
   while standing near the pad, for the bag use Bag preview and the `ViceLyfe: BAG` line.
| 38 | There is no plain Accident call type: every accident is critical; an old save's call type moves to the new numbering | air ambulance: there is no plain Accident call type: an old save's choice moves over, every accident is critical |
| 39 | Accident locations can be saved, removed, exported and used alone ("Saved only"); saved ones skip the room check | accident locations: Save accident location here, Remove last, Export, and Saved only uses nothing else |
| 40 | A saved VIP pad where a shipped named pad stands is dropped, so the name shows | VIP transfer: a saved pad where a shipped named pad stands is dropped, so the shipped name shows |
| 41 | A waiting VIP is put on the real ground (not the recorded pad height) and held until it is seen | waiting passenger: the ped is put on the real ground, a metre under where the pad was recorded, and let go at once |
| 42 | Hospital staff are put on the real ground the same way | air ambulance: staff made early are held, put on the real ground when it is seen, and let go |
| 43 | Police cars the game would not make are tried again, three times at most | air ambulance: police cars the game would not make are tried again, only the empty spots, at most three times |
| 44 | The mod name, folder id, version and the Bank plugin agree (ViceLyfe, scripts\vicelyfe, same version) | rename: the manifest, the mod and the plugin agree on the name ViceLyfe and the version |
| 45 | The main menu page has no Start jobs, Stop jobs, idle Free line or BuckMe balance (a payout warning shows only when the plugin is not ready) | menu: the main page has no Start jobs, Stop jobs, idle 'Free' line or BuckMe balance |
