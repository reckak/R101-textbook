-- Size the SVG plots drawn by R (fig-format: svg in _quarto.yml).
--
-- R writes SVG at 72 units per inch, so a plot 7 inches wide would be shown only
-- 504 px wide and the lightbox would not enlarge it (it never goes beyond the
-- natural size of an image). The filter therefore
--   * sets the display width in the text to DISPLAY_DPI pixels per inch, and
--   * declares a natural size ENLARGE times larger in the SVG file itself.
-- The drawing is not changed: its coordinates are given by viewBox.

local POINTS_PER_INCH = 72
local DISPLAY_DPI = 120
local ENLARGE = 2

local function read_file(path)
  local file = assert(io.open(path, "rb"))
  local text = file:read("a")
  file:close()
  return text
end

local function write_file(path, text)
  local file = assert(io.open(path, "wb"))
  file:write(text)
  file:close()
end

function Image(img)
  if not quarto.doc.is_format("html") or not img.src:match("figure%-html/[^/]+%.svg$") then
    return nil
  end

  local path = pandoc.path.join({ pandoc.path.directory(quarto.doc.input_file), img.src })
  local svg = read_file(path)
  local tag = svg:match("<svg[^>]*>")
  local width, height = (tag or ""):match('viewBox=["\']0%s+0%s+([%d.]+)%s+([%d.]+)["\']')
  if width == nil then
    error("svg-plots.lua: no viewBox in " .. path)
  end

  local display_width = math.floor(width / POINTS_PER_INCH * DISPLAY_DPI + 0.5)
  local display_height = math.floor(height / POINTS_PER_INCH * DISPLAY_DPI + 0.5)
  local sized_tag = tag
    :gsub('(%s)width=["\'][^"\']*["\']', '%1width="' .. ENLARGE * display_width .. '"', 1)
    :gsub('(%s)height=["\'][^"\']*["\']', '%1height="' .. ENLARGE * display_height .. '"', 1)
  local from, to = svg:find(tag, 1, true)
  write_file(path, svg:sub(1, from - 1) .. sized_tag .. svg:sub(to + 1))

  -- Respect a width given by the author (out-width).
  if img.attributes.width == nil and img.attributes.style == nil then
    img.attributes.width = tostring(display_width)
  end
  return img
end
