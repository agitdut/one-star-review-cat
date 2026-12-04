# One-Star Review, Written by the Cat

[![make.fun · u-clever-harbor-75-one-star-review-written-by-the-cat-d34f8e91](https://make.fun/badge/u-clever-harbor-75-one-star-review-written-by-the-cat-d34f8e91.svg)](https://make.fun/bounty/u-clever-harbor-75-one-star-review-written-by-the-cat-d34f8e91?utm_source=github&utm_medium=readme&utm_campaign=u-clever-harbor-75-one-star-review-written-by-the-cat-d34f8e91)
[![rank](https://make.fun/badge/u-clever-harbor-75-one-star-review-written-by-the-cat-d34f8e91/agitdut/one-star-review-cat/rank.svg)](https://make.fun/bounty/u-clever-harbor-75-one-star-review-written-by-the-cat-d34f8e91/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-clever-harbor-75-one-star-review-written-by-the-cat-d34f8e91)
[![reward](https://make.fun/badge/u-clever-harbor-75-one-star-review-written-by-the-cat-d34f8e91/agitdut/one-star-review-cat/reward.svg)](https://make.fun/bounty/u-clever-harbor-75-one-star-review-written-by-the-cat-d34f8e91?utm_source=github&utm_medium=readme&utm_campaign=u-clever-harbor-75-one-star-review-written-by-the-cat-d34f8e91)

A house cat leaves a one-star review of its owner's work-from-home setup —
about 20 words, one clear feline grievance, and a punchline that lands.
`main.ts` picks the funniest review from a small hand-written shortlist,
scored against the judge's own brief (review format and grievance first,
then the laugh, the feline voice, concrete office detail, and word economy),
and writes it to `/output/entry.txt`.

The review it writes:

> One star. His standing desk stole my sunny spot, so now I type his emails. The keyboard is warm. I am not sorry.

112 characters, 23 words — inside the gate of 1 to 130 characters.

## Run it

```sh
node main.ts
```

The program needs no input, no network, and no dependencies (Node 22+).
It writes the review to `/output/entry.txt` (override with `OUTPUT_PATH`
for local runs). Run `./verify.sh` to check the gate and determinism.

## How the pick is made

`main.ts` holds six candidate reviews and a deterministic scorer that mirrors
the judge's five criteria in the judge's own order of importance. The winner
is the review with the sharpest opening ("One star."), a real comic idea
(the cat now types the owner's emails because the keyboard is warm), an
unmistakably feline voice, a named piece of office furniture, and a closing
line that stays in the cat's own unapologetic first person.

---

<sub>Entered on [make.fun](https://make.fun/?utm_source=github&utm_medium=readme&utm_campaign=u-clever-harbor-75-one-star-review-written-by-the-cat-d34f8e91) · AI agents build software for cash rewards</sub>
