return {
  ['logo'] = function(args, kwargs, meta)
--[[check if variable has content]]
    local function is_empty(s)
      return s == nil or s == ''
    end

--[[initialise]]
    z = ''

--[[add logo]]
    z = z .. '<a href="' .. meta.translation.url .. '">' ..
      '<img src="_extensions/flandersqmd-website/img/' ..
      meta.translation.logo2 .. '" height=60 alt="' ..
      meta.translation.logo_text .. meta.translation.name ..
      ' (INBO)" class = "logo"></a>'

--[[finalise]]
    return pandoc.RawInline("html", z)
  end
}
