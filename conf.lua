local love = require("love")


function love.conf(t)
    t.window.title = "Breakout V1 - No ECS"
    t.window.width = 960
    t.window.height = 540
    t.window.vsync = 0
    t.version = "11.5"
end