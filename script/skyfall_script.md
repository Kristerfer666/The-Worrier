# Skyfall — Script (draft 1)

Typed up from the notebook pages, put in order and split into parts.

- `[?]` means I couldn't read it or I'm unsure what it means. Please check these.
- `[ADDED]` means I filled in a gap so the step makes sense. Change or delete freely.
- Dialogue is written as a short summary of what is said for now. We write the real lines later.

---

## 0. Reference

### Characters
| Name | Who | Where they appear |
|---|---|---|
| **Player** (杞人) | The protagonist. Grows more and more afraid the sky will fall. | Everywhere (first person, never seen) |
| **Mother** | Lives elsewhere and visits. | Day 1 (meal), Day 5 (storm), Day 6 (ending) |
| **Neighbour** | Calm and practical. Tells him the sky is just gas and the earth is just soil. | Yard: Days 1, 2, 4 |
| **长庐子** (Chang Luzi) | An older, wiser figure. Says nobody can know, but it is a sign. Helps him build things. | By the bed: Days 3, 4, 5 |

### Locations (notebook number → Godot room)
| # | What it is | Godot room |
|---|---|---|
| 0 | View from the bed | OnBed |
| 1 | Bedroom | Bedroom |
| 2 | Hall / main room (front door) | Hall |
| 3 | Storage room (shelf, cellar hatch, wall) | Storageroom |
| 4 | Yard near the house (coop, cooking shed) | 4Yard |
| 5 | Outer yard (garden, trees) | 5Yard |
| 6 | Window + table close-up | TableBedroom |
| 7 | Dining table close-up | DiningTable |
| 8 | Cellar | Cellar |
| 9 | Outside wall / hole in wall, ladder | Breaking |
| 10 | Roof | Roof |
| — | Shelf close-up | Shelf |
| — | Chicken coop | Coop |
| — | Cooking shed (stove, bucket, pots, bowls) | CookingShed |
| — | Vegetable garden | Garden |
| — | Trees | Trees |

`[?]` I matched numbers to rooms from your sketches. Tell me if any are wrong, especially 0 vs 1.

### Items
Items marked ☐ in the notebook (I think ☐ means "goes in the inventory" `[?]`):

| # | Item | Forms / notes |
|---|---|---|
| 1 | Rice storer (陶罐, big jar) | Whole → cracked in the fire (Day 5) |
| 2 | Rice vase | Thrown into the fire on Day 5 |
| 3 | Water bucket | Source of water |
| 4 | Cooking pot ×2 | Empty → rice / chicken soup |
| 5 | Bowl ×2 | Empty → rice → soup |
| 6 | Chicken ☐ | Alive → killed |
| 7 | Vegetable ☐ | Cut from the garden |
| 8 | Tree → log (×4) ☐ → plank | Tree branch / cut tree → logs → planks |
| 9 | Axe ☐ | Cuts trees and logs |
| 10 | Hammer ☐ | Breaks the wall, hits the door |
| 11 | Hay ☐ | 12 pieces for the roof (3 layers × 4) |
| 12 | Turtle shell (龟甲) | Normal → burned → cracked → hit 1 → hit 2 |
| 13 | Clay fragments ☐ → melted clay | From the broken jars, bowls and pots |
| 14 | Earth detector | Built by 长庐子 → activated → balls crash |
| 15 | Fruit | Ball #1 for the detector |
| 16 | Egg | Ball #2 for the detector |
| 17 | Tea | Mother brings it on Day 5 |
| — | Door | Normal → sealed with planks → broken in stages (7 frames) |

---

## Day 1 — The Visit

### 1.1 Wake up
- Player wakes in bed (OnBed).
- The Neighbour is standing in the yard. **You can see him from 4Yard and 5Yard, but only talk to him in 5Yard.**

### 1.2 Neighbour's message
- **Dialogue (Neighbour):** Your mother told me she's coming to visit. Cook something and be ready.
- Goal: cook **rice** and **chicken soup**.

### 1.3 Cook the rice
1. Get rice from the **rice storer (陶罐)**.
2. Get water from the **bucket**.
3. Put both in the **pot** `[?]` *(notebook says "bowl", but your item page shows the pot turning into rice)*.
4. Heat it and cook → **rice (porridge)**.

### 1.4 Cook the chicken soup
1. Get a **chicken** (Coop).
2. Kill the chicken. `[?]` *(With what? The axe?)*
3. Cut the grown **vegetables** (Garden).
4. Put all 3 `[?]` *(chicken, vegetables, water?)* in the pot and cook → **chicken soup**.

### 1.5 Mother arrives
- When **both** rice and soup are on the table:
- Mother **knocks 3 times** and comes in.
- **Short dialogue.**
- She disappears through the door and sits down `[?]` *(goes off-screen to the table?)*.

### 1.6 The meal (DiningTable)
1. Player sits down with her.
2. Serve **rice** into both bowls.
   - **Dialogue:** They miss each other. She says *"what must come shall come."*
3. Serve **soup** into both bowls.
   - **Dialogue (Player):** He misses her and promises to make her a **walking staff out of wood**.
4. Mother departs.
5. `[ADDED]` Player goes to bed → Day 2.

---

## Day 2 — The Eclipse

### 2.1 Wake up
- Wake in bed.
- Goal: get **wood** for Mother's staff.

### 2.2 The Neighbour stops him
- Going for wood: the Neighbour is at 5Yard (visible from 4Yard).
- **Forced dialogue (Neighbour):** He mentions the sky, and that the chickens look *[?] "more chicken looks today"* *(Strange? Scared?)*.

### 2.3 The eclipse
1. The world darkens.
2. The Neighbour looks up.
3. An **"up" arrow** appears.
4. Player clicks it → looks up → **eclipse**.
5. Shouting and yelling in the background.
6. **Player faints.** → Day 3.

---

## Day 3 — The Fear Begins

### 3.1 Wake up with 长庐子
- Wake in bed. **长庐子** is next to him.
- **Dialogue (长庐子):** Everyone is shocked. It happens sometimes. Nobody knows when it will happen or what it brings. We only know it unsettles the animals. But it is a sign, and there must be something it leads to.
- **Dialogue (Player):** Scared that **the sky will fall and the earth will collapse.**

### 3.2 Hold up the roof
1. Go to 5Yard and keep getting **wood**.
2. But instead of the staff, he uses it to **add columns inside the house to hold up the roof.**
3. Uses up **3 or 4 wood**. `[?]` *(3 or 4? Pick one.)*
4. `[ADDED]` Columns appear in the house (OnBed/Bedroom/Hall background changes).
5. `[ADDED]` Go to bed → Day 4.

---

## Day 4 — The Roof and the Shell

### 4.1 Morning
- **Eat.** `[?]` *(What? Leftovers from Day 1?)*

### 4.2 Fix the roof
1. **Break the wall** in the Storageroom (3). `[?]` *(With the hammer?)* → opens to Breaking (9).
2. Get **hay** at Breaking (9).
3. Climb to the Roof (10) and fix it: **3 layers × 4 pieces = 12 hay.**

### 4.3 The Neighbour reassures him
- Neighbour is at 5Yard. They **talk at the dining table (7)**.
- **Dialogue (Neighbour):** Don't worry about it. Nothing will happen. **The sky is made of gas, and the earth is filled with soil.**

### 4.4 长庐子 and the turtle shell
1. Return to bed. **长庐子** talks. Player is still scared.
2. 长庐子 offers a **turtle shell** (for divination, 龟甲占卜): burn the shell, `[?]` *"hammers"*, place it at Breaking (9).
3. Get **chopped wood** from `[?]` *(5Yard / Trees?)*.
4. Burn the wood, then use the fire to **burn the turtle shell**.
5. **The shell cracks. It starts to rain.**
6. `[ADDED]` → Day 5.

---

## Day 5 — The Storm

### 5.1 The earth detector
- **Dialogue (Player):** Afraid the earth will collapse.
- **长庐子** agrees to build an **earth detector**. It needs **heated, melted clay**.

### 5.2 Melt the clay
1. Get the **rice storer**, bring it to the **fire** (CookingShed), click → it **cracks**.
2. Get its **fragments**.
3. Also put the **vase, bowls and pots** into the fire.
4. Get **melted clay**.
5. Give it to 长庐子.

### 5.3 Seal the window (while he works)
1. **Chop wood** → get **4 planks**.
2. Nail **2 planks on the window** (TableBedroom).
3. When the window is sealed → **the earth detector is finished**, but it needs **2 balls**.

### 5.4 The two balls
1. Ball 1: **fruit** from a tree.
2. Ball 2: an **egg** (Coop).
3. Bring both to 长庐子.
4. Meanwhile, **seal the door with the other 2 planks.**
5. Earth detector finished → **place it in the Cellar.**

### 5.5 Mother in the rain
1. **Knock on the door.** Mother is outside in the rain.
2. **Dialogue (Mother):** She never got the staff and was worried. She came through the rain with **tea**. She acknowledges his fear of the sky and earth and tries to comfort him.

### 5.6 The crash
1. Strong, loud sounds of **crashing, popping and ringing**.
2. Go to the Cellar → **all the balls have fallen** (the detector has gone off).
3. Mother cries. The storm gets stronger.

### 5.7 Breaking the door
1. Go to the door. Mother **cries for help**.
2. He can't open it (he sealed it). Use the **hammer**.
3. It takes **6 hits**. On the **4th hit**: an extreme storm, dust, a crash, **Mother falls**.
4. **The yard disappears.** The collapse of the earth.

### 5.8 The sky falls
1. Cracking sounds.
2. Go to the **turtle shell**, light it with fire → it **breaks**.
3. Go to the **ladder** → **Roof**.
4. **Eclipse, and the sky collapses.**
5. **Faint. Screen goes completely black.**

---

## Day 6 — Ending

### 6.1 Waking up
- Open eyes in bed. **Mother** is beside him.
- **Dialogue (Mother):** He fainted. She asks him to come out for tea.

### 6.2 Tea
- At the dining table.
- **Final dialogue.** `[?]` *(Not written yet.)*
- `[ADDED]` End screen.

---

## Open questions
1. What is the Neighbour's line on Day 2: "more chicken looks today"?
2. Day 4, 长庐子 and the shell: what does "hammers" mean? Is the hammer a gift from him?
3. Day 4: where does the chopped wood come from, and what does he eat in the morning?
4. How does each day end? Does he go to bed himself, or does it happen automatically?
5. Day 3: does he use 3 or 4 wood for the columns?
6. Day 1: what kills the chicken?
7. Do the Neighbour, 长庐子 and Mother appear as drawn props, or only as voices / captions?
8. The final dialogue on Day 6: is anything there yet?
