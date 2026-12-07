MainMenu = {}
MainMenu.__index = MainMenu

function MainMenu.new()
    local self = {}
    setmetatable(self, MainMenu)

    self:load()

    return self
end

function MainMenu:load()

    main_menu = {
        {label="Continue", event= function() CurrentScene = GameRunner.new() end},
        {label="New Game", event= function() end},
        {label="Settings", event= function() self.curr_page = settings_menu end},
        {label="Exit", event= function() love.event.quit() end}
    }

    settings_menu = {
        {label="Music", event=function(key) end, vol=100},
        {label="Sound", event=function(key) end, vol=100},
        {label="Controls", event=function() end},
        {label="Back", event=function() self.curr_page = main_menu end}
    }

    self.curr_page = main_menu
    

    self.start_x = WindowWidth / 2
    self.start_y = WindowHeight / 5

    self.menu_color = {0.8, 0.8, 0.2}
    self.menu_select_color = {1, 1, 1}

    self.metamorphous_font = love.graphics.newFont("assets/fonts/CinzelDecorative-Regular.ttf", 32)

    self.gap = 60
    self.x_margin = 140

    self.curr_option = 1
end


function MainMenu:update(dt)
    
end

function MainMenu:draw()
    for i=1, #self.curr_page do
        local item = self.curr_page[i]
        local curr_y = self.start_y + (i-1) * self.gap

        if self.curr_option == i then
            love.graphics.setColor(self.menu_select_color)
        else
            love.graphics.setColor(self.menu_color)
        end
        
        love.graphics.setFont(self.metamorphous_font)

        local add = ""
        if item.val ~= nil then
            add = "  "..item.val
        end

        love.graphics.printf(
            item.label..add,
            self.start_x - self.x_margin,
            curr_y,
            2*self.x_margin,
            "center"
        )
    end
end

function MainMenu:keypressed(key)
    if key == "up" or key == "w" then
        self.curr_option = self.curr_option - 1
    elseif key == "down" or key == "s" then
        self.curr_option = self.curr_option + 1
    elseif (key=="left" or key=="a" or key=="right" or key=="d") and self.curr_page[self.curr_option].label == "Music" then
        changeMusic(key)
    elseif (key=="left" or key=="a" or key=="right" or key=="d") and self.curr_page[self.curr_option].label == "Sound" then
        changeSound(key)
    elseif key == "return" then
        self.curr_page[self.curr_option].event()
    end

    if self.curr_option < 1 then
        self.curr_option = #self.curr_page
    elseif self.curr_option > #self.curr_page then
        self.curr_option = 1
    end
end