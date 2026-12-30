![An in-game "NEW DONATION" alert, with a scoreboard display on the right showing the group, personal, and on-server totals, three milestones, and the campaign goal.](https://github.com/user-attachments/assets/f62b9bed-feee-41e4-b16a-3b16e37df0c3)

# Minecraft Charity Tracker

A Java Minecraft datapack (26.x/1.21.11+) designed to let you manually add your fundraising campaign total and milestones into your Minecraft world's scoreboard system for up to 16 simultaneous fundraisers! It needs no OP permissions after setup, works automatically in **Group** or **Solo** mode and handles dollars and cents. The only command you need is `/trigger MCT` and everything else is easily done through a series of on-screen menu dialogs.

## Features
- **Global Display:** a server-wide display that calculates all individual totals into a server-wide total. You can also create server-wide milestones for fun challenges or events when the group total grows!
- **16 Customizable Player Displays:** 16 Individual Player Displays showing each fundraiser's current campaign total, campaign goal, and upcoming milestones, with options for stretch goals as well.
  - **NOTE:** *Due to Minecraft limitations, if you're in **Group & Individual** mode, then each participant has to choose a **unique** color for themselves. We are using the "team" system in Minecraft to make this work, so your name will change color in chat, in the tab menu and above your head for anyone who is fundraising. I did add a "give all players a random color" button to prevent arguments over purple...I mean any colors.*
- **Stretch Goal Support:** Full support for stretch goals on top of your regular campaign goal, so people can see what's coming up even if you hit your goal before the year is out!
- **Simple Controls:** On-screen buttons and clickable chat messages to log donations, update milestones, change displays and more.
- **[Sync or Split Totals:](#sync-and-split-totals)** count every donation toward the group, or choose each time.
- **[Custom Headings:](#page-two-the-headings-page)** change the wording on your scoreboard displays.
- **Manual Control:** This datapack does NOT work in conjunction with DonorDrive or Tiltify. You will need to update your totals and milestones yourself. Plenty of room to edit if you make mistakes though!
- **Guided Setup:** Lots of in-game prompts to help you set up your own campaign and/or a group campaign (hopefully) without having to check back here too often!
- **Easy Trigger:** Easily open the menu to perform all functions by typing `/trigger MCT` in chat (OP not required) which will open the menu dialog and from there you can control the entire datapack.
  - **Optional:** Two [Add-On Datapacks](#add-on-datapacks) make the menu easier to open. One adds a button to Minecraft's Pause Menu, and the other lets you assign a keyboard shortcut. *(Or install both!)*
- **Fully Removable:** I tried as hard as I could to provide an easy push-button "Remove Datapack" function to clean ALL the information off your world if you decide it's not for you, or you just want to start over fresh. (OP Required on servers)

## Links
[Modrinth](https://modrinth.com/datapack/charity-tracker)  |  [GitHub](https://github.com/WildWestDan/MinecraftCharityTracker)

## Sections
- [Installation](#installation)
- [Add-On Datapacks](#add-on-datapacks)
- [Initial Configuration](#initial-configuration)
- [User Guide](#user-guide)
  - [Choose Your Color](#choose-your-color)
  - [Creating Goals & Milestones](#creating-your-goals-and-milestones)
    - [Page One: Campaign/Group Goals](#page-one-monetary-campaigngroup-goals)
    - [Page Two: The Headings Page](#page-two-the-headings-page)
    - [All Other Milestone Pages](#all-other-milestone-pages)
  - [Updating Your Goals and Milestones Later](#updating-your-goals-and-milestones-later)
  - [Choosing Your Milestones](#choosing-your-milestones)
  - [Adding & Subtracting Donations](#adding-and-subtracting-donations)
  - [Sync and Split Totals](#sync-and-split-totals)
  - [Switching Displays](#switching-displays)
  - [Group Config](#group-config)
- [AI Disclosure](#contains-ai-generated-code)

<h2 id="installation">Installation</h2>

1. Download the latest `.zip` from the **[Releases](https://github.com/WildWestDan/MinecraftCharityTracker/releases)** tab.
2. Drop the file into your world's `datapacks/` folder.
3. **Singleplayer:** Save and Quit to Title. **Multiplayer Server:** fully restart your server. `/reload` will NOT work yet.
4. Type `/reload` after you reconnect. I know I said that wouldn't work, but now that you reconnected it's different.

**NOTE:** *On a Singleplayer world, you will get a warning every time you load the world because the "dialog" menus are still considered experimental (as of writing this). I would definitely back up the first time, but you **should** be fine even without it.*

![Minecraft warning message when loading a singleplayer world that uses the dialog feature](https://github.com/user-attachments/assets/3cae02b7-36bb-4376-847f-634d73d4606a)

<h2 id="add-on-datapacks">Add-On Datapacks</h2>

Installed separately.
#### [Pause Button Add-On](https://modrinth.com/datapack/mct_pauseaddon)
- Adds a "Minecraft Charity Tracker" button to the Minecraft Pause Menu to open this datapack's menus more easily.

![Minecraft's Pause Menu with the Minecraft Charity Tracker button added.](https://github.com/user-attachments/assets/57091c36-c305-4243-99d9-42a02ce0e922)

#### [Quick Actions Add-On](https://modrinth.com/datapack/mct_quickaddon)
- Lets you use your quick actions button in Minecraft to open this datapack's menus more easily.


<h2 id="initial-configuration">Initial Configuration</h2>

When you first initialize the datapack, it will start a series of menu dialogs and clickable chat messages that should walk you through most of setting up. But if you get stuck, it's spelled out in my usual overly wordy descriptions below.

- After restart, log into your singleplayer world or server and type `/reload`
  - *You must have commands enabled on a singleplayer world or be OP on a server*.
- Click the [Initialize] text in the chat window to run the initial setup function for the datapack.

![Minecraft chat message with the Initialize text button](https://github.com/user-attachments/assets/664b80b8-d110-4170-b58c-4dee98d8df3c)

- Confirm the command execution (`/function mct:init`) to actually start the initialization.
  - *This is the part that requires OP on the server. Regular server members can't run functions directly. Once the initialization is complete, everything else is done with triggers which are open to all players. The more you know!*

![Command Execution warning with Run Command and Back buttons.](https://github.com/user-attachments/assets/416743e2-919b-4f6a-9f37-f355e3b33a40)

- Next decide which mode you are planning to use the tracker in.
  - **Solo Fundraiser**
    - Are you a *solo fundraiser* on a singleplayer world, or the only one fundraising on a multiplayer server? Choose "Solo Fundraiser" and you'll be able to see your own totals and milestones etc. but no one else on the server needs to!
  - **Group Total Only**
    - Are you a server full of fundraisers *all working towards one goal* but you don't care about seeing your own campaign information? Choose "Group Total Only" and there's only one global display that everyone shares.
  - **Group & Individual Displays**
    - Are you a server full of fundraisers and you have a group goal but *ALSO* want to have your own campaign information right in front of you? Choose "Group & Individual Displays" to be able to switch back and forth between looking at your own campaign information, the group information, or nothing at all. All without affecting what the other fundraisers are showing!

![Initial setup menu with three buttons to let players choose what mode they want to use the datapack in](https://github.com/user-attachments/assets/61ae9c1f-9005-45b0-845d-a82359bf0c8e)

<h2 id="user-guide">User Guide</h2>
<h3 id="choose-your-color">Choose Your Color</h3>

From the `Main Menu` (`/trigger MCT` or one of the [Add-On](#add-on-datapacks) datapacks listed above) select `Personal Config`.

![The Main Menu dialog window with the 8 buttons available](https://github.com/user-attachments/assets/8eca99b1-c6b8-4daf-8873-f7b703b06642)

- Select "Choose Fundraiser Color."

![The Personal Config menu that lets you choose/remove a fundraiser color or create/edit milestones and more.](https://github.com/user-attachments/assets/ac459f91-a532-465d-be6e-faa43cf7661e)

*The two "Global Display (Solo)" buttons only appear if you're a Solo Fundraiser. In **Group** mode, admins have them in the `Group Config (OP)` menu.*

- Pick your favorite color that's not already taken.
  - If you're a Solo Fundraiser on a multiplayer server, "White" is the best choice, so you don't stand out. Or choose to stand out, I'm not your dad!
  - If you're fundraising with a group, please leave "White" open. Players without a color need it to hide the Global Display.
  - There can only be one fundraiser per color. Some of these are easier to read than others, so there's a "Remove Fundraiser Color" button there as well.
  - **NOTE:** *Removing your color will delete all your campaign data, so try a few colors before getting too far down the next steps!*

![The Choose Your Team Color menu with a button for each of the 16 Minecraft color options.](https://github.com/user-attachments/assets/1232403f-48fe-4c8e-9e0f-466fa5da1e21)

<h3 id="creating-your-goals-and-milestones">Creating Your Goals and Milestones</h3>

DO NOT SIGN THE BOOK

*This next part is going to move into a written book. I cannot emphasize enough how much you DO NOT want to sign this book. If you sign the book, any typing and editing you put into that book was wasted and you'll have to do it again. I'm gonna say that again later.*

This process is the same for individual fundraisers' goals & milestones and the server group goals & milestones as a whole. The only difference is which save button you push.
- The datapack just dropped a partially filled out book as a template for how to set your goals, stretch goals *(optional)* and milestones *(optional)* into your inventory.
- Open the book. You know you want to. Also you have to or we're not getting any further!

<h4 id="page-one-monetary-campaigngroup-goals">Page One: Monetary Campaign/Group Goals</h4>

![Page one of the personal milestones book. Described in more detail below](https://github.com/user-attachments/assets/6d0f755f-7f8e-41ee-be07-d2eb1e52dd39)

- The book is very specifically formatted to let the datapack read from it.
  - The top two lines on each page *MUST* be the same as what is in the book now.
  - The first two pages are unique, but all other pages after that are exactly the same.
  - This first page is for your overall campaign goal (how much you want to raise this year) on line 1 followed by your stretch goal, if you have one, on line 2.
  - The top line will always require a dollar sign ($) followed by numerals only, except for the [headings page](#page-two-the-headings-page). *(Sorry French-Canadian fundraisers, it can't be the other way around!)*
  - On the first page, the second line is the same format.

<h4 id="page-two-the-headings-page">Page Two: The Headings Page</h4>

!! You MUST leave line 1 as "Headings" or your headings will be added as your first milestone (and that'll look super weird). !!

Page two is the headings page in both the personal and group milestone books. It has to have "Headings" at the top of the page.

![Visual Description of which heading is which.](https://github.com/user-attachments/assets/10319f66-dbfc-45f1-869c-f619ecc09337)

Custom Headings Notes:
- Make sure that you keep the lines in the same order.\*
  - \*"Group Total" isn't in your personal milestone book. That one comes from the group book.
- Any lines you leave blank will be reset to default, but if you delete a line and the rest move up one everything will be weird!
- The "Stretch Goal" text can't be changed. If anyone comes up with a really compelling reason I'll add it in when I'm being less lazy.
- The headings in your personal milestones book ONLY change your personal display, not anyone else's.\*
  - \*If you choose **Solo** mode and have the [Global Display](#switching-displays) **ON** the custom headings from your [Personal Display](#switching-displays) will show to everyone.
- Deleting the Headings page keeps your current customizations (if any).
- [Removing your color](#choose-your-color), or an admin removing you from a color, resets all heading customizations.

What changes when you customize the Group Headings:
- Main Heading - Changes for all who look at the Global Display
- Group Total - Changes the Group Total on **all** Personal Displays
- Group Goal - Changes for all who look at the Global Display

Custom Headings Example:

![Personal Display in Split mode with custom headings: Fundraising Fun!, Group Total, Total Total, World Total, and Campaign Goalie which doesn't even make sense...](https://github.com/user-attachments/assets/26b679b6-af1d-4ca0-a4fc-7ebe2bd6005a)

<h4 id="all-other-milestone-pages">All Other Milestone Pages</h4>

![Page Three of either milestone book showing the first example milestone. Described in more detail below.](https://github.com/user-attachments/assets/77309484-e604-48f0-a653-a10b1d13177f)

- All the rest of the pages (Pages 3+) are for your Campaign Milestones. You enter one milestone per page in ascending order.
  - The top line is your monetary milestone and will always require a dollar sign ($) followed by numerals only.
  - The second line is a short description of what happens when you raise the amount of money from line 1.
  - There's technically not a limit to how long you can make your description except the longer it is, the more screen space the display will take up.
    - Generally try to fit it onto one line in the book and it won't be too obnoxious.
  - Fill out as many milestones as you have (if any) on their own pages and then close it.
 
 !! DO NOT SIGN THE BOOK !!

 - If you still see the chat message with the [Save Book] or [Save Group Book] text, you can simply click that and it will save whichever book you're working on.

![A Minecraft chat message with the Save Book text](https://github.com/user-attachments/assets/19d2cb7b-9f01-4167-8ff8-c8b686d73981)

- If that text has scrolled away, you can save from the `Personal Config Menu` (`Main Menu > Personal Config`) or the `Group Config Menu` (`Main Menu > Group Config (OP)`). The buttons are the same color on each.
  - You can trash that book now. We'll see how to get it back in the [next section](#updating-your-goals-and-milestones-later).

![The Personal Config menu with the Save/Update button](https://github.com/user-attachments/assets/ac459f91-a532-465d-be6e-faa43cf7661e)

<h3 id="updating-your-goals-and-milestones-later">Updating Your Goals and Milestones Later</h3>

- In the image above, you see the "Create / Edit Milestones" button? Any time you want to change a goal, click that and the datapack will give you a new book with all your current goals and milestones pre-populated. Follow the [same steps](#creating-your-goals-and-milestones) to save your updates.
  - **NOTE:** *Saving the book completely overwrites ALL goals and milestones, so don't just fill out one page trying to add it to the end of your current milestones. Deleting the headings page will keep your default or customized headings the way they are.*
 
!! I REALLY WANT YOU TO NOT SIGN THE BOOK !!

<h3 id="choosing-your-milestones">Choosing Your Milestones</h3>

*This is something that won't be important right away, but I'm putting it here just to keep it all together.*
- Click the "Select Visible Milestones" button on the `Main Menu` (`/trigger MCT`) or `Group Config Menu` (`Main Menu > Group Config (OP)`) and a chat message will appear.
- All of the dollar amounts for the milestones you put in your book will appear here.
  - Select the dollar amount that is next highest above your current total collected for the year. That will put that milestone and the next two (or fewer) milestones on your display.
  - **NOTE:** *It should automatically change the text at the bottom of your display from "Goal" to "Stretch" (and back) when you activate the milestone that would have the stretch goal next, or when your total goes above your campaign goal. There are also menu buttons to manually swap them back and forth.*

![The Milestone switching chat message with multiple dollar amounts that you can click on](https://github.com/user-attachments/assets/c18a8fec-5054-4e9f-8e8d-8cbb9281b283)

<h3 id="adding-and-subtracting-donations">Adding and Subtracting Donations</h3>

It sorta feels like this should have been first, right? But we got here in the end. Honestly, if you're still reading this, you're a champ!
- Open the `Main Menu` (`/trigger MCT` or one of the [Add-On](#add-on-datapacks) datapacks listed above) and click the "Add / Remove Donation" button on the top. If you made it to here and this is the step you got stuck on, I'm almost impressed.
- There are two text fields here. The top field is for dollars, and the bottom field is for cents.
  - BOTH OF THESE FIELDS CAN ONLY ACCEPT NUMBERS
    - *Ok, technically they can accept anything, but anything that's not a number will break everything.*
  - The Dollars field can have up to 6 digits.
  - The Cents field MUST HAVE TWO DIGITS AT ALL TIMES!!
    - The math will not math right if it's only 1 digit or blank. You can't go over 2, so that's not a worry.
  - Push the "Add Amount" button to increase your total by that amount.
    - This will add that amount to your total as well as the group total unless you're in **[Split](#sync-and-split-totals)** mode.
  - Push the "Subtract Amount" button if you made an error and you are correcting it. It shouldn't let you go negative.
    - This will not send out an alert to the whole server, so no one will know you can't do math.
  - There is also an "Undo Last" button in the `Donations` menu as well as in the chat message whenever you add or subtract a donation. Just in case! *You can only undo once.*

![The Donations Menu with its two number fields and Add and Subtract buttons.](https://github.com/user-attachments/assets/7e2ef2f1-980b-42a7-b20b-49c711135dd2)

<h3 id="sync-and-split-totals">Sync and Split Totals</h3>

When fundraising with a group of people on a server you can add all your totals together. Some groups will want all their individual totals to combine into one big group total regardless of whether they were playing in that world at the time of the donations. That's how the datapack works by default in **Group** mode. But some groups may want ONLY the donations received WHILE playing on that server to count towards the group, but an individual may still want to display their OWN campaign total as well as how much they've raised while playing in the world and contributing towards the server's group total. That's where **Split** mode comes in!

**Split** mode is an option for individuals playing on a server using **Group** mode. It gives individual users an extra set of buttons in their `Donations Menu` that allow that user to add, subtract, or set their own totals WITHOUT affecting the group total as well as adding and subtracting WHILE affecting the group total!

![The Split mode donations menu with buttons to add/subtract with the group or without as well as setting personal total.](https://github.com/user-attachments/assets/a8870704-42b5-448c-8c3b-337b6ef97774)

#### Notes about Sync vs. Split mode
- In **Sync** mode, every donation (and correction) counts towards the group goal.
- In **Split** mode, individuals can choose to affect the group total or not.
  - Subtractions in **Split** mode should make sure that you can't subtract more than your on-server total from the group total.
- The **"Set Personal Total"** option is there (in **Split** mode) so you can simply enter your current campaign total instead of doing math and adding the difference from the last time you updated your total in the world.
- The NEW DONATION alert only appears for donations that count toward the group.
- Undo reverses exactly what your last donation changed, even if you've switched modes since.

<h3 id="switching-displays">Switching Displays</h3>

![The personal Display with two milestones and an active Stretch Goal](https://github.com/user-attachments/assets/ec291cbb-d61d-44fd-a0c0-ffa4cc70c174)

There are three display modes:
- **Personal Display**
  - This is your own campaign Display. It has your personal campaign's current total, your milestones (if you set any), and your goal/stretch goal (if you set one).
  - It can also show the group total for everyone on the server if you're using the datapack on a server with others who have selected a color for their own campaigns.
  - It can even show your campaign total separate from your in-world/server total if you're operating in **[Split](#sync-and-split-totals)** mode.
  - If you are the only fundraiser on a multiplayer server, you can also turn this on for everyone else to see it in the `Personal Config Menu` (`Main Menu > Personal Config`) with the "Show/Hide Global Display (Solo)" buttons.
    - By default it does NOT show your campaign Display to the rest of the server when in **Solo** mode.
- **Global Display**
  - This is the Server-Wide Display. It has the total for everyone raising money on the server as well as any group milestones you or your admin team set during setup.
  - This will show when there is more than one player who picked a color or if the datapack was set to **Group Total Only** mode.
- **No Display (Hide)**
  - This will hide your display. I'm not sure what else to say about it.
  - It works without a color too, as long as nobody has claimed "White".
  - In **Group** mode, admins can hide the Global Display for everyone from the `Group Config` menu.

To switch your Display, click one of the buttons in the `Main Menu` (`/trigger MCT`).
- **NOTE:** *Swapping Displays only affects YOUR view and not the view of everyone else on the server, EXCEPT when a **Solo** fundraiser clicks "Global Display". That turns it on for everyone.*

![The Main Menu dialog window with the 8 buttons available](https://github.com/user-attachments/assets/8eca99b1-c6b8-4daf-8873-f7b703b06642)

<h3 id="group-config">Group Config</h3>

The person who ran the initialization function is automatically given permission to access the `Group Config` menu. 
- To give others (or yourself if you didn't do the initialization) access to the `Group Config` menu, an OP can type `/tag <player> add mct_grant_group_config` in chat. That will give them permanent access to the `Group Config` menu.
- To remove it, an OP can type `/tag <player> remove mct_grant_group_config`.

<h4 id="contains-ai-generated-code">Contains AI-generated code</h4>
<details>
<summary>About half of this is vibe-coded, even though I wanted to do more myself.</summary>

* I'm not great at the storage and macro logic. That's a shame because this entire project is literally storing and recalling data.
* I'm also bad at loops. I've tried for 30 years to wrap my head around them, and I just can't. So iterating through the 16 teams/colors broke my brain.
* But I will argue that the logic itself is mine. I can read and edit the whole datapack, I just couldn't come up with the systems themselves.
* This is based on an earlier datapack that I had made just for the server I play on which was WAY simpler and made completely by me.
* I DID write this readme by hand though (with some AI help on proofreading and formatting). You can tell because it's SUPER long and I talk a lot...
* For what it's worth, it does feel a little icky, but use the tools available to you I guess? It's for a good cause at least.
</details>
