# Changelog

## 1.4.1

- Now on CurseForge, so updates can come through the CurseForge app. The addon itself works the same as 1.4.0.

## 1.4.0

- Joined tab: who joined the guild, with who whispered or invited them, and a count per recruiter on top.
- Shared between recruiters: a player one of you whispered is left alone by the others, whether they use this addon or Cys's UI. After login you get what you missed from a recruiter who is online.
- Members who joined while you were offline show after your next login.
- Joined and other recruiters in the settings: switch sharing off, hide the tab, or pick how many days it goes back.
- `/cysrecruit joined` lists the new members in chat.

## 1.3.0

- A new window, in the look of Cys's UI: Replies, Follow up, Left and Levels are tabs with a count, a gold dot shows where something is new, and every row has the class picture. This session's numbers sit on top.
- The arrow at the top folds the window down to its controls.
- The chat beside the window is as tall as the window, so you see more of the conversation.
- Looking for: recruit only healers, tanks or DPS, or only the classes you pick. Each choice has its own classes and its own message, and only those classes get a whisper. Switch in the recruiter window or in the settings.
- {class} in your messages fills in the player's class.
- Works with the do not invite list in Cys's Guild Hall: nobody on it gets a whisper, and a red note shows if they answer or you invite them.
- Fixed: changing the levels while a search was out could add searches for the old levels.

## 1.2.0

- Chat beside the window: click a player who answered to read the whole conversation and answer there. Messages you type in the normal chat show in it too, and a gold line marks players whose last message you haven't read.
- Ready answers: pick one of your own texts from the list, change it if you like, and press Enter. Five answers and a reminder, under Your answers in the settings.
- The /ginvite line to copy now sits at the bottom of that chat. Invite takes you to it.
- Follow up: players who said yes but aren't in the guild yet get their own list, once they're invited, turned the invite down, or an hour went by. Remind types your reminder for you to send. They leave the list when they join, or after 14 days (you pick).
- The line under Recruiting now says what a search found, for example 55 Warrior: all 50 have a guild. Before, it only said Nobody new.
- The welcome message for new members now goes out by itself a few seconds after they join, also while you're AFK. Before, it waited for your next key press and could show up minutes late.
- Fixed: searches in crowded level ranges no longer spend minutes on level by level and letter by letter when everyone listed already has a guild.
- Fixed: whispers failing with "The game is refusing whispers sent by addons". The message was over the game's 255 characters once the player's name and your guild were filled in. It now shortens the name to fit, and the settings page shows the length.
- Fixed: on the settings page, Count members seen in the last showed only "days" without the number. The value box is now as wide as its text needs.

## 1.1.0

- **Removed before**: the recruiter remembers who was removed from the guild, also after the name clears from the Left the guild list. They are not whispered again, and a red note shows when they answer, leave again or join. It counts removals seen from now on, plus the ones still on the list.
- A **?** on that note means only the first name matches, so it may be someone else.
- Shift-click x on the Left the guild list to forget a removal.
- Fixed: searches in crowded level ranges find more players. The game lists 50 at most and Cys's recruiter didn't notice when a list was full, so it kept seeing the same people. Full ranges are now searched again by class, then by level, then by letters in the name.
- Searches run every 7 seconds instead of 10.

## 1.0.0

First release: the Guild Recruiter from Cys's UI as its own addon, for players who don't use the UI.

- Searches /who for players without a guild in your level range and whispers them your message, one step per key press or click
- Never whispers the same player twice within the days you pick
- Players who answer show in a small window: interested ones in gold, questions in white, with an Invite button
- When the game refuses whispers sent by addons, you send them yourself: click "Click to whisper Name" in the window, then press Enter (it tries sending by itself again every 10 minutes)
- 20 seconds between whispers by default
- Players it can't whisper for another reason are skipped for the rest of the session; the first one says why in chat, and it stops after 10 in a row
- Optional welcome message in guild chat for new members (only one recruiter welcomes each new member)
- Left the guild: players who left or were removed, including while you were offline
- Guild levels: members per level bracket, thin brackets marked, click one to recruit those levels
- Also recruiting: guildies running this recruiter or Cys's UI's, and the levels they're on
- Minimap button: left-click opens the recruiter, right-click opens its settings
- Settings window of its own, also reachable from Options > AddOns
- With Cys's UI installed and its Guild Recruiter switched on, this addon stays out of the way and /cysrecruit opens the UI's recruiter
