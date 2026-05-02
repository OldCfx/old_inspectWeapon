# old_inspectWeapon

A lightweight, standalone weapon inspection script for FiveM that focuses on fluidity and performance.

---

![Preview](preview.gif)

## Features

*   **Standalone**: Works independently of any framework (ESX, QBCore, etc.).
*   **Smart Cancellation**: Automatically stops the animation if the player starts aiming or shooting.
*   **Manual Cancellation**: Players can interrupt the animation at any time using a dedicated key.
*   **Movement Support**: Utilizes upper-body animation flags, allowing players to walk while inspecting.
*   **Performance Optimized**: Handles animation dictionary requests and cleanup dynamically to save memory.
*   **Grouped Configuration**: Flexible structure allowing multiple weapon groups to share the same animation settings.

---

## Controls

*   **[G]**: Trigger weapon inspection.
*   **[X]**: Cancel animation manually.
*   **[Right Click]**: Automatic cancel via aiming.
*   **[Left Click]**: Automatic cancel via shooting.

---

## Configuration

The script behavior is managed through the `shared/config.lua` file.

```lua
Config = {}

Config.Settings = {
    CancelOnAim = true,
    CancelOnShoot = true,
    CancelKey = 73,
    MovementAllowed = true,
    WaitTime = 0
}

Config.Animations = {
    {
        groups = {
            `GROUP_PISTOL`,
            `GROUP_SHOTGUN`,
            `GROUP_SMG`,
            `GROUP_RIFLE`,
            `GROUP_SNIPER`,
            `GROUP_MG`,
            `GROUP_STUNGUN`,
            `GROUP_HEAVY`,
            `GROUP_THROWN`
        },
        dict = "weapons@first_person@aim_idle@p_m_zero@pistol@shared@fidgets@c",
        anim = "fidget_med_loop"
    }
}
```

---

## Installation

1.  Download the repository.
2.  Place the `old_inspectWeapon` folder into your resources directory.
3.  Add `ensure old_inspectWeapon` to your `server.cfg`.
4.  Restart your server or start the resource.

---