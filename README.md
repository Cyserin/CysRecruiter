# Cys's Guild Recruiter

A guild recruiter for WoW Forever. It finds players without a guild with /who, whispers them your message and lists the ones who answer so you can invite them.

It's the Guild Recruiter from [Cys's UI](https://github.com/Cyserin/CysUI), on its own, for anyone who wants the recruiter without the whole UI.

## How it works

- **Press Start, then play as usual.** The game only allows /who from a real key press or click, so each key press or click on the game world takes one step: a /who search or one whisper. Your keys still work as normal. It pauses in combat, battlegrounds and arenas.
- **Who gets whispered:** players without a guild in your level range, never the same player twice within the days you pick. Full lists (50 players) are searched again in smaller parts.
- **Looking for:** everyone, healers, tanks, DPS, or the classes you pick. Each choice has its own classes and its own message.
- **Replies:** players who answer show in the window, interested ones in gold and questions in white. Click one to read the conversation and answer beside the window, with ready-made answers you can change. Invite shows the `/ginvite Name` line there to copy into chat (Ctrl+C, Enter, Ctrl+V, Enter). The game only lets you invite players yourself, never an addon. Your guild rank must be allowed to invite.
- **Follow up:** players who said yes but aren't in the guild yet, with a reminder you can send.
- **Welcome:** an optional welcome in guild chat when someone joins. When several guildies run the recruiter, only one of them welcomes each new member.
- **Joined:** new members with who whispered or invited them, and a count per recruiter.
- **Shared between recruiters:** when several guildies recruit, nobody gets a whisper from two of you. It goes over a hidden guild channel, and after login you get what you missed from a recruiter who is online. You can switch it off.
- **Left the guild:** players who left or were removed, with who removed them. Players who left while you were offline show after your next login.
- **Guild levels:** members per level bracket from the guild roster, with each bracket's share of the guild. Thin brackets are marked. Click a bracket to recruit those levels.
- **Also recruiting:** guildies running the recruiter right now and the levels they're on, so you can pick other levels.

Your message can use `{first}` (their first name), `{name}` (their whole name), `{class}` (their class) and `{guild}` (your guild).

## Commands

| Command | What it does |
| --- | --- |
| `/cysrecruit` or `/crecruit` | Open or close the recruiter window |
| `/cysrecruit start` / `stop` | Start or stop recruiting |
| `/cysrecruit settings` | Open the settings |
| `/cysrecruit follow` | List players to follow up |
| `/cysrecruit joined` | List new members and who recruited them |
| `/cysrecruit left` | List players who left the guild |
| `/cysrecruit levels` | Members per level bracket |
| `/cysrecruit reset` | Clear the whisper history for this realm |
| `/cysrecruit minimap` | Hide or show the minimap button |

Minimap button: left-click opens the recruiter, right-click opens its settings, drag to move it.

## Works with other addons

The recruiter runs on its own. If you also have **Cys's Guild Hall**, it skips players on your guild's do not invite list and points them out in red if they answer. Without Guild Hall it only knows the removals it saw itself.

## Using Cys's UI too?

Cys's UI already includes this recruiter. If you have both installed and the UI's Guild Recruiter is switched on, this addon stays out of the way and `/cysrecruit` opens the UI's recruiter. Switch Guild Recruiter off in `/cui` to use this addon instead. Guildies on either version see each other under Also recruiting, share their whispers, and fill the same Joined list.

## License

MIT
