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


        },
        dict = "weapons@first_person@aim_idle@p_m_zero@pistol@shared@fidgets@c",
        anim = "fidget_med_loop"
    },

}
