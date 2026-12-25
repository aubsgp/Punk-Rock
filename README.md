About
========
This is a tool for separating music audio from sfx in Pokemon Platinum and derived romhacks. The lua script stops the game from playing the music, and communicates to the executable what music is currently playing. The exe then plays the music the game would otherwise be playing. This lets you, for instance, have normal speed music while playing on speedup, as well as separate audio channels for music and sfx (mainly useful for editing). 

Installation
========
1) Go [here](https://github.com/aubsgp/Punk-Rock/releases) for releases.
2) IF DESMUME: Extract the contents of the .zip into your DeSmuME folder. That is to say, "lua51.dll" should sit in the same folder as your DeSmuME application.
(If you already have a copy of lua51.dll from installing another lua script, this is fine, and you do not need to overwrite it.)  
IF BIZHAWK: Copy the contents of ONLY the Punk-Rock folder itself into the Bizhawk folder. That is to say, "Soundproof.lua" should sit next to EmuHawk. 

Setup
========
1) Open PunkRock.exe. A file manager window should appear. In it, select the .nds ROM you are playing. The program will read the file and extract the music, so it knows what to play.
2) In your emulator, while playing the game, run Soundproof.lua.
3) Et voila.

Controls
========
You can toggle the music with Backspace. If you want to change which key is used, you can do so by editing the Soundproof.lua file: ctrl+f "backspace", then replace it with whichever key you like. A list of keys may be found [here](https://github.com/TASEmulators/desmume/blob/master/desmume/src/lua-engine.cpp#L4065).

<b>VERY IMPORTANT</b>: Bear in mind that you cannot use normal DeSmuME speedup while running ANY persistent Lua script. The reason for this is that DeSmuME's speedup doesn't just uncap the framerate, it also tells the emulator to skip rendering most of the frames -- unfortunately, this causes unplayable stuttering for most Lua scripts, which run on a frame-by-frame basis. If you want to have speedup while running any lua script, you must instead use - or = to adjust your framerate target, or else set up a hotkey to toggle limiting framerate. This will give you the same sped-up gameplay, without breaking this or any other lua scripts you're using.

Dependencies
========
https://github.com/kode54/SSEQPlayer: Used in PunkRock.exe to generate the samples for the music extracted from the .nds file. <br>
https://github.com/mackron/miniaudio: Used in PunkRock.exe to play the music, using the samples generated from the SSEQPlayer.

FAQ
========
- Q: Will this work with other .nds games?

    A: For DSPRE romhacks of Platinum, and vanilla Platinum itself: it should work out-the-box, although I haven't tested it extensively. Other NDS games will not immediately be compatible, however. 
    
- Q: Will you ever make it compatible with other .nds games? 

    A: Maybe other Pokemon games, but not right this minute.

- Q: Is it okay if I fork the project and do so myself?

    A: Be my guest! PunkRock.exe ought to be compatible with the majority of NDS games, and LiquidVoice.dll is just a "bridge" connecting the music player (PunkRock) with the lua script that detects game behavior (Soundproof). So the only thing that needs modifying will be Soundproof. How hard this is depends on what you're intending to modify:
    - For HGSS, DP, their romhacks, and binary hacks of Platinum: There are two specific static addresses that will need hunting down. You can find these by cloning the relevant decompilation project, building, and then grep-ing the main.nef file for sPlayer and sSoundSystem. Go ahead and copy the addresses you find into the SoundProof.lua file, and that should probably be sufficient. 
    - For (most) other NDS games: You'll want to find and replace those same static addresses, same as with Pokemon games. However, while the underlying NitroSystem and NitroSDK libraries should be consistent across most NDS games, how they're used is almost certainly not, so you'll most likely need to rewrite much of SoundProof.lua from scratch to accommodate this.
  
  If the game in question doesn't use NitroSystem or NitroSDK libraries, or doesn't use the SSEQ format for music, I'm afraid far more extensive reworks will be needed, and you'll basically have to start from scratch. 

- Q: What about 3DS games? <br>

    A: Unfortunately, almost none of this project would be reusable towards 3DS games, which have a different filesystem, a different sound architecture, and run on different emulators. I have no intention of supporting them at this time, and I would expect others to get little of value from this project in trying to do so themselves.

- Q: I have an issue not listed on this page, what do I do?

    A: Feel free to ping me in the PK channel of Jan's discord. I may not see it immediately, but I'm happy to answer any questions and receptive to hearing about any bugs. You can also create an issue on this repo, if you have specifically found a bug.

License
========
[MIT No Attribution](https://github.com/aws/mit-0)
