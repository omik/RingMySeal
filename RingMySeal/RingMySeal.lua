
local f = CreateFrame("Frame")

local DURACION_SELLO = 30
local AVISO_ANTES = 5

local expiracion = nil
local avisado = false
local tiempo = 0

local sellos = {
    ["sello de rectitud"] = true,
    ["sello de mando"] = true,
    ["sello de cruzado"] = true,
    ["sello de luz"] = true,
    ["sello de sabiduría"] = true,
    ["sello de justicia"] = true,
    ["sello de furia"] = true,

    -- Inglés
    ["seal of righteousness"] = true,
    ["seal of command"] = true,
    ["seal of the crusader"] = true,
    ["seal of light"] = true,
    ["seal of wisdom"] = true,
    ["seal of justice"] = true,
    ["seal of fury"] = true,
}

f:RegisterEvent("UNIT_SPELLCAST_SUCCEEDED")

f:SetScript("OnEvent", function(self, event, unit, castGUID, spellID)
    if unit ~= "player" then return end

    local nombre = C_Spell.GetSpellName(spellID)

    if not nombre then return end

    nombre = string.lower(nombre)

    if sellos[nombre] then
        expiracion = GetTime() + DURACION_SELLO
        avisado = false
    end
end)

f:SetScript("OnUpdate", function(self, elapsed)
    if not expiracion then return end

    tiempo = tiempo + elapsed
    if tiempo < 0.1 then return end
    tiempo = 0

    local restante = expiracion - GetTime()

    if restante > 0 and restante <= AVISO_ANTES and not avisado then
        PlaySound(8959)
        avisado = true
    elseif restante <= 0 then
        expiracion = nil
        avisado = false
    end
end)