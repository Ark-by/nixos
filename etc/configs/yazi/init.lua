-- =========================================
-- Mouse settings
-- =========================================

local DOUBLE_CLICK_INTERVAL = 0.35
local last_left_click = nil

local function get_time()
    local t = ya.time()

    if type(t) == "number" then
        return t
    end

    return t.unix
end


-- =========================================
-- File list mouse actions
-- =========================================

function Entity:click(event, up)
    if up or event.is_middle then
        return
    end

    local file = self._file
    if not file then
        return
    end

    local url = tostring(file.url)

    -- Right click: Open With
    if event.is_right then
        last_left_click = nil

        ya.emit("reveal", { file.url })
        ya.emit("open", {
            interactive = true,
            hovered = true,
        })

        return
    end

    if not event.is_left then
        return
    end

    local now = get_time()

    -- Double click
    if last_left_click
        and last_left_click.url == url
        and now - last_left_click.time <= DOUBLE_CLICK_INTERVAL
    then
        last_left_click = nil

        ya.emit("reveal", { file.url })

        if file.cha.is_dir then
            ya.emit("enter", {})
        else
            ya.emit("open", {
                hovered = true,
            })
        end

        return
    end

    -- Single click
    last_left_click = {
        url = url,
        time = now,
    }

    ya.emit("reveal", { file.url })
end


-- =========================================
-- Parent directory button in the header
-- =========================================

local function parent_button()
    return ui.Span(" ↑ "):style(th.mgr.cwd)
end

-- Кнопка живёт в шапке панели (строка с путём), а не первой строкой списка.
-- order = 500 -> левее пути (у cwd order = 1000).
Header:children_add(parent_button, 500, Header.LEFT)

function Header:click(event, up)
    if up or not event.is_left then
        return
    end

    -- первые 6 колонок шапки — кнопка " ↑ "
    if event.x - self._area.x < 3 then
        ya.emit("leave", {})
    end
end

function Current:empty()
    local s

    if self._folder.files.filter then
        s = "No filter results"
    else
        local done, err = self._folder.stage()
        s = not done and "Loading..."
            or not err and "No items"
            or string.format("Error: %s", err)
    end

    return {
        ui.Text({ ui.Line { s } }):area(self._area):wrap(ui.Wrap.YES),
        table.unpack(Dnd:new(self._area):redraw()),
    }
end


function Current:redraw()
    local files = self._folder.window

    if #files == 0 then
        return self:empty()
    end

    local left, right = {}, {}

    for _, f in ipairs(files) do
        local entity = Entity:new(f)

        left[#left + 1] = entity:redraw()
        right[#right + 1] = Linemode:new(f):redraw()

        local max = math.max(
            0,
            self._area.w - right[#right]:width()
        )

        left[#left]:truncate {
            max = max,
            ellipsis = entity:ellipsis(max),
        }
    end

    return {
        ui.Text(left):area(self._area),
        ui.Text(right):area(self._area):align(ui.Align.RIGHT),
        table.unpack(Dnd:new(self._area):redraw()),
    }
end


-- =========================================
-- Mouse clicks in current directory panel
-- =========================================

function Current:click(event, up)
    if up or event.is_middle then
        return
    elseif event.is_back then
        return ya.emit("back", {})
    elseif event.is_forward then
        return ya.emit("forward", {})
    end

    local y = event.y - self._area.y + 1
    local file = self._folder.window[y]

    if file then
        Entity:new(file):click(event, up)
    end
end
