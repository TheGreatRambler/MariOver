# MariOver
The backend of [The Mario Maker 2 API](https://tgrcode.com/mm2/docs/). Hey Nintendo, it's MariOver.

For more reading materials on this project check out:
* [Mario Maker 2 Comments](https://tgrcode.com/posts/mario_maker_2_comments)
* [Mario Maker 2 Datasets](https://tgrcode.com/posts/mario_maker_2_datasets)
* [A Mario ML Diffusion Model](https://tgrcode.com/posts/a_mario_ml_diffusion_model)
* [Mario Maker 2 Ninjis](https://tgrcode.com/posts/mario_maker_2_ninjis)

# Setting up
Install [just](https://github.com/casey/just), then:
0. Run `just install`
1. Obtain `PRODINFO` and `prod.keys`.
    1. Run `Lockpick_RCM` and download `prod.keys`, which is in `/switch` on your SD card, onto your PC
    2. `PRODINFO` can be obtained using `Memloader`, contained within `Tegra RCM GUI`, combined with `NxNandManager`
    3. Start `Memloader` with `rawNAND` and run `NxNandManager`. Press `Options->Configure keyset` and import your `prod.keys`
    4. Choose the `linux` device in `File->Open drive` and right click `PRODINFO` and click `Decrypt and dump to file`
    5. Close `NxNandManager` and hold the power button on your switch to shut it off
    7. Put `PRODINFO.dec` and `prod.keys` into a new folder in this repository named `ConsoleData`
2. Obtain `8000000000000010` and `8000000000000110`
    1. Download `TegraExplorer` to your switch and boot into it
    2. Browse EMMC and navigate to `SYSTEM/save/8000000000000010`, copying it to your clipboard. Navigate back to the `sd` card and paste it there
    3. Download that file from your switch and place it in `ConsoleData`
    4. Repeat with `SYSTEM/save/8000000000000110`
3. Run `just generate`
4. Add the 2 letter country code of the host switch to `webserver_args.json` if it is not `US`
4. When you update your switch and `NintendoClients` has updated, run `just update-nintendoclients` and run `just generate` again

Set `backend_max_connections` in `webserver_args.json` (default `1`) to allow that multiple concurrent backend connections to upstream servers, but do note that the safety of this is unclear. Likewise, you can set `backend_max_idle_seconds` (default `1800`) do define how many seconds each upstream connection should be kept open idlding before being closed.

# Running
`just start` starts the server on port 9876, or pass another port with `just start 1234`. Documentation can be found at `http://localhost:1234/docs/`.

The server can also be built and run in Docker with `just docker-test`.

# Deploying
`just rsync` syncs the console data to the webserver configured at the top of the `justfile`.
