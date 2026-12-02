require 'Items/ProceduralDistributions'

local function registerAsLoot(item, chance, allocation)
    local distribution = ProceduralDistributions.list[allocation]
    if distribution and distribution.items then
        table.insert(distribution.items, item)
        table.insert(distribution.items, chance)
    end
end

registerAsLoot("SpoonEnYo.SpoonBible", 0.6, "BookstoreBooks");
registerAsLoot("SpoonEnYo.SpoonBible", 0.2, "PostOfficeBooks");
registerAsLoot("SpoonEnYo.SpoonBible", 0.5, "LibraryBooks");
registerAsLoot("SpoonEnYo.SpoonBible", 1, "LivingRoomShelf");
registerAsLoot("SpoonEnYo.SpoonBible", 0.1, "ClassroomShelves");
registerAsLoot("SpoonEnYo.SpoonBible", 0.1, "ClassroomMisc");
registerAsLoot("SpoonEnYo.SpoonBible", 0.3, "BedroomSidetable");
