-- The three achievements whose pictures are bugs keep their names. The pictures become
-- existing icons: the engineer for the people who attack, the stone wall for a destroyed
-- settlement until the nests have an icon of their own, and the tank for the vehicle.

local person = require("prototypes.person")

local function use_icons(type_name, name, icons)
  local achievement = data.raw[type_name][name]
  achievement.icon = nil
  achievement.icon_size = nil
  achievement.icons = icons
end

use_icons("group-attack-achievement", "it-stinks-and-they-dont-like-it", person.icons({}))
use_icons("kill-achievement", "pest-control", {{icon = "__base__/graphics/icons/wall.png"}})
use_icons("kill-achievement", "steamrolled", {{icon = "__base__/graphics/icons/tank.png"}})
