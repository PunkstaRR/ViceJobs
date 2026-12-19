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
| 8 | Donor transfer: nurse with a bag boards at one pad and is handed over at another | air ambulance: donor transfer: a nurse |
| 9 | The bag position is tuned in the menu, saved, applied at once | bag: the position is tuned in the menu |
| 10 | The bag is not visible sticking out of the helicopter | bag: the position is tuned in the menu (stowed part) |
| 10b | The bag hangs upright at her hip, sized from the model, not floating | bag: by default it hangs upright at her right hip |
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
| 20 | The helipad list comes from helipads.txt only (no save/export menu) | air ambulance: the set-up menu entries are gone |
| 21 | Traffic near the scene is held | air ambulance: traffic near the scene is held |
| 22 | Hospital staff wait on the pad and hand over | air ambulance: the hospital staff wait on the pad |

## When something is reported again

1. Add the missing case to the test for that row (or a new row) and make the test fail first.
2. Fix it. Run `texlua tools/test.lua`, `texlua tools/fuzz.lua 4` and `texlua tools/check_requirements.lua`.
3. In game, the log lines to send back start with `ViceJobs:`; for pads use Air ambulance > Helipad report (to the log)
   while standing near the pad, for the bag use Bag preview and the `ViceJobs: BAG` line.
