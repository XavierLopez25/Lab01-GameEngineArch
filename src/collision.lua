local Collision = {}

function Collision.rectsOverlap(a, b)
-- AABB implementation
    if a.x + a.w < b.x then
        return false
    end
    if a.x > b.x + b.w then
        return false
    end
    if a.y + a.h < b.y then
        return false
    end
    if a.y > b.y + b.h then
        return false
    end

  return true
end

return Collision
