# Water Polo Crowd Stats: App Outline

## Overview

A native iOS app where parents and fans each track one or two stats for a game, and the app merges everyone's work into one full box score. Splitting the load lets youth and small-club teams get stats they could never staff a full stat crew for.

- **Who it's for:** parents and fans keeping stats for their athletes, coaches, and teams.
- **Core loop:** find a team, open a game on its schedule, pick the stats you'll track, tap through the game, submit to the shared box score.
- **Social side:** follow teams, see box scores and player stat lines, and share them.

## Core concepts

| Concept | What it is | Key fields |
| --- | --- | --- |
| User | Anyone with a profile | Name, photo, teams followed, games tracked |
| Team | A club or squad, created by a user | Name, age group, level, location, admins, visibility (public, or private for underage teams) |
| Roster | Players on a team | Cap number, name, position, goalie flag |
| Schedule | A team's list of games | Date, time, opponent, venue |
| Game | One match between two teams | Teams, date, status (upcoming, live, final), final score |
| Tracking session | One user tracking chosen stats in one game | User, game, stats chosen, start and end time |
| Stat event | A single tap during a session | Stat type, player, team, period, game clock (optional) |
| Box score | The merged totals for a game | Per player and per team totals, plus who contributed each stat |

## Key user flows

**Set up a team (team admin):** sign up, create a team, add the roster, add the schedule, invite admins or share the team.

**Track a game (parent or fan):** find a team, open a game, see which stats are already claimed, pick yours, track live (tap stat then player, one-tap undo), end and review, submit.

**View and share:** open a box score (live or final), see team and player lines with tracker counts, share a box score or a player's season line.

## Stats catalog

| Group | Stat | Notes |
| --- | --- | --- |
| Shooting | Goal | Tags: even, power play (6 on 5), penalty, counterattack |
| Shooting | Shot attempt | Outcome: goal, saved, blocked, missed |
| Shooting | Assist | Linked to a goal when possible |
| Possession | Steal | |
| Possession | Turnover | Includes offensive fouls |
| Possession | Sprint won | Start of each period |
| Fouls | Exclusion drawn | 20-second ejection earned |
| Fouls | Exclusion committed | Counts toward the 3-foul limit |
| Fouls | Penalty drawn | 5-meter penalty earned |
| Fouls | Penalty committed | Counts toward the 3-foul limit |
| Fouls | Misconduct or brutality | Game ejection |
| Fouls | Card | Yellow or red |
| Defense | Field block | |
| Goalie | Save | |
| Goalie | Goal against | |
| Goalie | Penalty save | |
| Team | Timeout | |
| Team | Power play result | Scored or not, per 6 on 5 chance |

Derived: shooting %, save %, personal fouls.

## Merging submissions

The box score is built per stat, per team ("slot").

| Situation | Box score shows |
| --- | --- |
| One tracker | Their numbers, marked "1 tracker" |
| Several agree | Those numbers, marked "verified" |
| Several disagree | Primary tracker's numbers, flagged for admin review |
| Nobody tracked | Blank, not zero |
| Final score known | Goal totals checked against it |

First to claim a slot is primary; others join as backups. Events sync live. Trackers can edit until an admin marks the game final.

## Decisions

| Question | Decision |
| --- | --- |
| Who can create a team | Anyone. If a similar team exists, show a note first. |
| Box scores | Each team page shows a box score with both that team and the opponent. |
| Game clock | Optional on every stat. Period always recorded. |
| Youth privacy | Underage teams are private and invite-only for viewing. Parents can invite other parents. |
| League view | Not in the first version. |

## Stack

SwiftUI (iOS), Supabase (auth, database, realtime), GitHub.
