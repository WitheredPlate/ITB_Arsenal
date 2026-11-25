local function ffrg_onModsInitialized()
    -- ffrg_SpawnController.AppendSpawner{
    --     identifier = "ffrg_Slug",
    --     category = "Core",
    --     max_pawns = 3,
    --     leader = true,
    --     lock = 3,
    --     leaderLock = 3
    -- }
    -- ffrg_SpawnController.AppendSpawner{
    --     identifier = "ffrg_Snail",
    --     category = "Unique",
    --     max_pawns = 2,
    --     leader = true,
    --     lock = 4,
    --     leaderLock = 4
    -- }
    -- ffrg_SpawnController.AppendSpawner{
    --     identifier = "ffrg_Snail",
    --     category = "Unique",
    --     max_pawns = 2,
    --     leader = true,
    --     lock = 4,
    --     leaderLock = 4
    -- }
    ffrg_SpawnController.AppendSpawner{
        identifier = "ffrg_Jelly_Speed",
        category = "Leaders",
        lock = 4
    }
    -- ffrg_SpawnController.AppendBasicExclusion(
    --     "artillery",
    --     "ffrg_Snail"
    -- )
    ffrg_SpawnController.AddBasicExclusion(
        "postmortal",
        {
            "ffrg_Slug",
            "ffrg_Snail",
            "Jelly_Spider"

        }
    )
    ffrg_SpawnController.ExclusionTail(
        "postmortal",
        {
            "Jelly_Fire",
            "Jelly_Explode",
            "Mission_JellyBoss"

        }
    )
end
modApi.events.onModsInitialized:subscribe(ffrg_onModsInitialized)


