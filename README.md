# unitree_h2_edu

Unitree H2 EDU humanoid open-source code, curated by [MiRobot](https://www.mirobot.ai) for **ROKO**, MiRobot's robotics programming IDE.

This repository brings Unitree Robotics' publicly released code for the full-size **Unitree H2** humanoid together in one place: SDKs, ROS 2, simulation, reinforcement learning, robot models, teleoperation and tools. It keeps everything in sync with the original repositories and is the base that ROKO integrates with.

> All code under `upstream/` is © Unitree Robotics (HangZhou YuShu Technology Co., Ltd) and is redistributed unmodified under its original licence. See [NOTICE.md](NOTICE.md).

## Which robots this is for

Unitree only opens its SDK ("secondary development") on the **H2 EDU** editions, so this code runs on the **H2 EDU** (including H2 Plus EDU configurations). It does **not** run on the standard H2, which only runs built-in behaviours.

Unitree's public code also covers H2 variants: **H2 Plus**, **H2X** (low-level examples in `unitree_sdk2/example/h2x`), **H2-D** (examples for its mobile base, waist, height control and arms in `unitree_sdk2/example/h2/h2d`) and **H2A**. Robot descriptions for each are in `upstream/unitree_ros/robots`.

Unitree has not published hand services specifically for the H2 yet; check Unitree's Secondary Development Manual for the hand options on your configuration.

## Getting the code

This repository links several large projects, so most users should clone the main repo and then fetch only what they need:

```bash
git clone https://github.com/mirobotdev/unitree_h2_edu.git
cd unitree_h2_edu
git submodule update --init --recursive upstream/unitree_mujoco upstream/unitree_rl_mjlab upstream/xr_teleoperate
```

To get everything:

```bash
git clone --recurse-submodules https://github.com/mirobotdev/unitree_h2_edu.git
```

Some linked projects store files in Git LFS. Install [Git LFS](https://git-lfs.com) (`git lfs install`) before cloning if you need them.

## What's inside

### Core SDK and ROS 2

| Folder | What it is | Licence | How it's included |
|---|---|---|---|
| `upstream/unitree_sdk2` | Official C++ SDK: H2 locomotion and arm actions, low-level control, H2-D base/waist/arm examples (`example/h2`), H2X low-level examples (`example/h2x`) | BSD-3-Clause | Copied (subtree) |
| `upstream/unitree_sdk2_python` | Python interface for unitree_sdk2, with the `unitree_sdk2py/h2` locomotion client | BSD-3-Clause | Copied (subtree) |
| `upstream/unitree_ros2` | ROS 2 messages (`unitree_hg`) and H2 examples (locomotion client, ankle swing) | BSD-3-Clause | Copied (subtree) |

### Simulation and reinforcement learning

| Folder | What it is | Licence | How it's included |
|---|---|---|---|
| `upstream/unitree_rl_mjlab` | Reinforcement learning on MuJoCo, with H2 and H2X tasks and `deploy/robots/h2` | Apache-2.0 | Linked (submodule; ~270 MB) |
| `upstream/unitree_mujoco` | MuJoCo simulator that runs the same SDK code as the real robot (`unitree_robots/h2`) | BSD-3-Clause | Linked (submodule; ~330 MB) |
| `upstream/unitree_sim_isaaclab` | Isaac Lab simulation of H2-D manipulation tasks (`tasks/h2d_tasks`) | Apache-2.0 | Linked (submodule) |

### Robot models

| Folder | What it is | Licence | How it's included |
|---|---|---|---|
| `upstream/unitree_ros` | ROS 1 descriptions: `h2_description`, `h2_plus`, `h2x_description`, `h2d_description`, `h2a_description` | BSD-3-Clause | Linked (submodule; ~1.4 GB) |
| `upstream/unitree_model` | Unitree robot models (USD), including H2 and H2 Plus | BSD-3-Clause | Linked (submodule; Git LFS) |

### Teleoperation and tools

| Folder | What it is | Licence | How it's included |
|---|---|---|---|
| `upstream/xr_teleoperate` | Teleoperate the H2 with Apple Vision Pro, PICO or Meta Quest | Apache-2.0 | Linked (submodule) |
| `upstream/uni_calib` | Head-camera calibration, including the H2-D | Apache-2.0 | Linked (submodule) |

`roko/` holds MiRobot's ROKO integration for the H2 EDU (Apache-2.0). `platform.yaml` is the machine-readable version of these tables that ROKO reads.

## Requirements (from Unitree's documentation)

- Ubuntu 20.04 or 22.04, x86_64 or aarch64
- ROS 2 Humble (recommended) or Foxy, with Cyclone DDS
- A wired Ethernet connection to the robot for SDK and ROS 2 control
- Individual projects (Isaac Lab, MuJoCo, XR teleoperation) have their own requirements; see each folder's README

## Keeping in sync with Unitree

A GitHub Action (`.github/workflows/sync-upstream.yml`) runs weekly. It pulls Unitree's latest changes into `upstream/` and opens a pull request for review, so nothing changes on `main` without a check. You can also run it by hand from the **Actions** tab, or locally:

```bash
./scripts/sync_upstream.sh
```

Files under `upstream/` are not edited in place. MiRobot fixes to Unitree code are offered back to Unitree as pull requests, and MiRobot's own work goes in `roko/`.

## Licence

MiRobot's own code in this repository is licensed under the [Apache License 2.0](LICENSE). Code under `upstream/` keeps the licence of its original repository. See [NOTICE.md](NOTICE.md).

"MiRobot" and "ROKO" are trademarks of MiRobot Global Pty Ltd. "Unitree" and "H2" belong to HangZhou YuShu Technology Co., Ltd. The Apache licence grants no trademark rights.
