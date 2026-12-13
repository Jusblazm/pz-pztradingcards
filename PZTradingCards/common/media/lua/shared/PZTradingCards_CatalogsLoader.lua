-- PZTradingCards_CatalogsLoader

if getActivatedMods():contains("JusMailOrderCatalogs") then
    local registrar = require("MailOrderCatalogs_CatalogRegistrar")

    local function registerCatalogs()
        local site = require("catalogs/spiffotradingcards_com")
        local catalog = "Base.PZTradingCardsCatalog"
        registrar.registerWebsite(site, catalog)
        local site = require("catalogs/scalpersrus_net")
        local catalog = "Base.ScalpersRUsCatalog"
        registrar.registerWebsite(site, catalog)
    end
    Events.OnInitGlobalModData.Add(registerCatalogs)
    Events.OnGameStart.Add(registerCatalogs)
end