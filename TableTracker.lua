
TableTracker = LibStub("AceAddon-3.0"):NewAddon("TableTracker","AceConsole-3.0","AceComm-3.0", "AceEvent-3.0", "AceTimer-3.0")
local L = LibStub("AceLocale-3.0"):GetLocale("TableTracker")
local settingMenu = LibStub("AceConfigDialog-3.0")
local astrola = DongleStub("TTAstrolabe-1.0")
local AceConfig = LibStub("AceConfig-3.0")



local tooltip = CreateFrame("GameTooltip", "MGTooltip", UIParent, "GameTooltipTemplate")
tooltip.lines = {}

local placedObjectList = {};

local placeTable = {}


placeTable[87644] = {Name=L["SEAFOOD_FEAST"],Duration = 300, Icon = "Interface\\AddOns\\TableTracker\\Images\\Sea Food Feast", effectType = "Place",
	tooltipdescript = function (unit)return L["SEAFOOD_FEAST"].." - "..UnitName(unit)end}
placeTable[57426] = {Name=L["FISH_FEAST"],Duration = 300, Icon = "Interface\\AddOns\\TableTracker\\Images\\Fish Feast", effectType = "Place",
	tooltipdescript = function (unit)return L["FISH_FEAST"].." - ".. UnitName(unit)end}
placeTable[87643] = {Name=L["B_DRAGON_FEAST"],Duration = 300, Icon = "Interface\\AddOns\\TableTracker\\Images\\Dragon Feast", effectType = "Place",
	tooltipdescript = function (unit)return L["B_DRAGON_FEAST"].." - ".. UnitName(unit)end}
placeTable[87915] = {Name=L["GOBLIN_FEAST"],Duration = 300, Icon = "Interface\\AddOns\\TableTracker\\Images\\BBQ", effectType = "Place",
	tooltipdescript = function (unit)return L["GOBLIN_FEAST"].." - ".. UnitName(unit)end}
placeTable[92649] = {Name=L["SMALL_CAUL"],Duration = 600, Icon = "Interface\\AddOns\\TableTracker\\Images\\Battle Cauldron", effectType = "Place",
	tooltipdescript = function (unit)return L["SMALL_CAUL"].." - ".. UnitName(unit)end}
placeTable[92712] = {Name=L["BIG_CAUL"],Duration = 600, Icon = "Interface\\AddOns\\TableTracker\\Images\\Big Battle Cauldron", effectType = "Place",
	tooltipdescript = function (unit)return L["BIG_CAUL"].." - ".. UnitName(unit)end}
placeTable[92827] = {Name=L["MAGE_TABLE"],Duration = 180, Icon = "Interface\\AddOns\\TableTracker\\Images\\mage table", effectType = "Place",
	tooltipdescript = function (unit)return L["MAGE_TABLE"].." - ".. UnitName(unit)end}
placeTable[29893] = {Name=L["SOULWELL"],Duration = 180, Icon = "Interface\\AddOns\\TableTracker\\Images\\Soulwell", effectType = "Place",
	tooltipdescript = function (unit)return L["SOULWELL"].." - ".. UnitName(unit)end}
placeTable[83958] = {Name=L["MOBILE_BANKING"],Duration = 300, Icon = "Interface\\AddOns\\TableTracker\\Images\\Mobile Bank", effectType = "Place",
	tooltipdescript = function (unit)return L["MOBILE_BANKING"].." - ".. UnitName(unit).." "..L["OF"].." <"..GetGuildInfo(unit)..">" end}

groupObjectBase = {}

function TableTracker:ObjectExpires(inputTable)
	astrola:RemoveIconFromMinimap(groupObjectBase[inputTable[1]][inputTable[2]].icons[inputTable[3]].minimap)--Unknown glitch
	groupObjectBase[inputTable[1]][inputTable[2]].icons[inputTable[3]]=nil
	groupObjectBase[inputTable[1]][inputTable[2]].count = groupObjectBase[inputTable[1]][inputTable[2]].count - 1
end

function TableTracker:AddObject(spellID, casterID)
	local m, f, x, y = astrola:GetUnitPosition(UnitName(casterID), true)

	name = UnitName(casterID)
	
	if groupObjectBase[name] == nil then

		--groupObjectBase[name] = { }
		groupObjectBase[name] = {}
		groupObjectBase[name][87644] = {count = 0, icons ={}}
		groupObjectBase[name][57426] = {count = 0, icons ={}}
		groupObjectBase[name][87643] = {count = 0, icons ={}}
		groupObjectBase[name][87915] = {count = 0, icons ={}}
		groupObjectBase[name][92649] = {count = 0, icons ={}}
		groupObjectBase[name][92712] = {count = 0, icons ={}}
		groupObjectBase[name][92827] = {count = 0, icons ={}}
		groupObjectBase[name][66241] = {count = 0, icons ={}}
		groupObjectBase[name][29893] = {count = 0, icons ={}}
		groupObjectBase[name][122] = {count = 0, icons ={}} --Testing object, Remove later
		--placeTable[122]
	end
	groupObjectBase[UnitName(casterID)][spellID].count = groupObjectBase[UnitName(casterID)][spellID].count+1
	TableTracker:AddIconToMinimap(UnitName(casterID), spellID,tonumber(m), f, x, y, placeTable[spellID].Icon, groupObjectBase[UnitName(casterID)][spellID].count)
	inputTable = {}
	inputTable[1]=UnitName(casterID)
	inputTable[2]=spellID
	inputTable[3]=groupObjectBase[UnitName(casterID)][spellID].count
	TableTracker:ScheduleTimer("ObjectExpires",placeTable[spellID].Duration,inputTable)
	TableTracker:SendCommMessage("TableTracker","PlacementExact".."~"..spellID.."~"..m.."~"..f.."~"..x.."~"..y.."~"..casterID.."~"..groupObjectBase[UnitName(casterID)][spellID].count.."~"..placeTable[spellID].Duration,"RAID")
	if ACTIVE == false then
		return false
	end
	TableTracker:TTprint(placeTable[spellID].Name.." "..L["HAS_BEEN_PLACED"]..".  "..L["LOC_ADDED_MINIMAP"])
end
--66241
--87644
--Mage Rune
--Dragon Feast
--BBQ
--Mage Table appears
--Soulwell appears
--20 cauldron
--Fish Feast
--Great Feast
--Train
--Guild Banner
--Warrior Banner 1
--Warrior Banner 2
--Warrior Banner 3
--Lock portal place


NeooptionTable = {
		name = "TableTracker",
		handler = TableTracker,
		type = 'group',
		args = {

				on =   {
									name="Toggle On/Off",
									desc = L["ON_TOG_DES"],
									type = "execute",
									func ="ToggleOn"
						}
				}
			}

LibStub("AceConfig-3.0"):RegisterOptionsTable("TableTracker", NeooptionTable, {"ttracker"})

function TableTracker:ToggleOn()
	ACTIVE = ACTIVE == false
	if ACTIVE then
		TableTracker:TTprint(L["ON"])
	else
		TableTracker:TTprint(L["OFF"])
	end
end

--TableTracker:AddIconToMinimap(UnitName(casterID), spellID,m, f, x, y, placeTable[spellID].Icon, groupObjectBase[UnitName(casterID)][spellID].count)
function TableTracker:AddIconToMinimap(casterName, spellID,m, f, x, y, ico, couunt)
	if ACTIVE == false then
		return false
	end
	local minimap = CreateFrame("Button", nil, minimapParent)
	minimap:SetHeight(20)
	minimap:SetWidth(20)
	
	minimap.icon = minimap:CreateTexture("BACKGROUND")
	minimap.icon:SetTexture(ico)

	minimap.special = {sid = spellID, cast = casterName, count =couunt}
	minimap:SetScript("OnEnter", markerOnEnter)
    minimap:SetScript("OnLeave", markerOnLeave)
	--minimap:SetScript("OnClick", Minimap_OnClick)
	minimap.icon:SetPoint("CENTER", 0, 0)
	minimap.icon:SetHeight(12)
	minimap.icon:SetWidth(12)
--	minimap.arrow = minimap:CreateTexture("BACKGROUND")
	--minimap.arrow:SetTexture("Interface\\AddOns\\MageGate\\Images\\Chevron Arrow")
--	minimap.arrow:SetPoint("CENTER", 0 ,0)
--	minimap.arrow:SetHeight(40)
--	minimap.arrow:SetWidth(40)
--	minimap.arrow:Hide()
	
	point = {}
	point.m = m
    point.f = f
    point.x = x
    point.y = y
    point.show_world = true
    point.show_minimap = true
	point.minimap = minimap
	groupObjectBase[casterName][spellID].icons[couunt] = point

	astrola:PlaceIconOnMinimap(point.minimap, m, tonumber(f), tonumber(x), tonumber(y))
end


function markerOnEnter(self, motion)
	GameTooltip:SetOwner(self, "ANCHOR_TOPRIGHT")
	GameTooltip:SetText(placeTable[self.special.sid].tooltipdescript(self.special.cast))
	GameTooltip:Show()
end
function TableTracker:markerOnLeave(selfl, motion)
	GameTooltip:Hide()
end


---------------------------------------------------- Timer Functions ----------------------------------------------------

---------------------------------------------------- Ace3 Functions ----------------------------------------------------
function TableTracker:OnInitialize()
	
	if ACTIVE == nil then
		ACTIVE = true
	end
	self:RegisterEvent("UNIT_SPELLCAST_START")
	self:RegisterEvent("UNIT_SPELLCAST_STOP")
	self:RegisterEvent("UNIT_SPELLCAST_SUCCEEDED")
	self:RegisterEvent("UNIT_SPELLCAST_FAILED_QUIET")
	self:RegisterEvent("UNIT_SPELLCAST_INTERRUPTED") 
	self:RegisterEvent("UNIT_SPELLCAST_CHANNEL_STOP")
	self:RegisterEvent("UNIT_SPELLCAST_CHANNEL_START")
	self:RegisterComm("TableTracker")
  
end
function TableTracker:OnEnable()

	self:RegisterEvent("UNIT_SPELLCAST_START")
	self:RegisterEvent("UNIT_SPELLCAST_STOP")
	self:RegisterEvent("UNIT_SPELLCAST_SUCCEEDED")
	self:RegisterEvent("UNIT_SPELLCAST_FAILED_QUIET")
	self:RegisterEvent("UNIT_SPELLCAST_INTERRUPTED") 
	self:RegisterEvent("UNIT_SPELLCAST_CHANNEL_STOP")
	self:RegisterEvent("UNIT_SPELLCAST_CHANNEL_START")
end

function TableTracker:OnDisable()
	self:UnregisterEvent("UNIT_SPELLCAST_START")
	self:UnregisterEvent("UNIT_SPELLCAST_STOP")
	self:UnregisterEvent("UNIT_SPELLCAST_SUCCEEDED")
	self:UnregisterEvent("UNIT_SPELLCAST_FAILED_QUIET")
	self:UnregisterEvent("UNIT_SPELLCAST_INTERRUPTED") 
	self:UnregisterEvent("UNIT_SPELLCAST_CHANNEL_STOP")
	self:UnregisterEvent("UNIT_SPELLCAST_CHANNEL_START")
end

---------------------------------------------------- Event Handling ----------------------------------------------------

function TableTracker:UNIT_SPELLCAST_START(eveName, unitID, spell, rank, lineID, spellID)

end

function TableTracker:UNIT_SPELLCAST_CHANNEL_START(eveName, unitID, spell, rank, lineID, spellID)
	
	if placeTable[spellID] ~= nil then
		if placeTable[spellID].effectType == "Place" then

			--TableTracker:AddObject(UnitName(unitID), spellID)
		end
	end

end
function TableTracker:UNIT_SPELLCAST_CHANNEL_STOP(eveName, unitID, spell, rank, lineID, spellID)

end

function TableTracker:UNIT_SPELLCAST_STOP(eveName, unitID, spell, rank, lineID, spellID)

end
function TableTracker:UNIT_SPELLCAST_SUCCEEDED(eveName, unitID, spell, rank, lineID, spellID)
	
	if placeTable[spellID] ~= nil then
		if placeTable[spellID].effectType == "Place" then

			TableTracker:AddObject(spellID,unitID)
			
		end					--PlacementExact~[Object ID]~Map~f~X~Y~Placer~count
	end

end
function TableTracker:UNIT_SPELLCAST_INTERRUPTED(eveName, unitID, spell, rank, lineID, spellID)
	if spellID == 92827 then

		
	end
end
function TableTracker:UNIT_SPELLCAST_FAILED_QUIET(eveName, unitID, spell, rank, lineID, spellID)
	
end
---------------------------------------------------- Settings Methods ----------------------------------------------------

---------------------------------------------------- Utility Functions ----------------------------------------------------

function TableTracker:TTprint(s)
	DEFAULT_CHAT_FRAME:AddMessage(("|cffff6a00<|r|cffff6a00%s|r|cffff6a00>|r %s"):format(tostring("TableTracker"), tostring(s..".")))
end

function TableTracker:PublicBroadcast(mess)

end
function TableTracker:BreakUpAddonMess(mess)
	parts = {}
	str = mess
	i=strfind(str,"~")
	
	while i~= nil do
		tinsert(parts,strsub(str,1,i-1))
		str=(strsub(str, i+1))
		--print(str)
		i=(strfind(str,"~"))
	end
	
	return parts
end
function TableTracker:AddObjectFromMessage(spellID, casterID, m,f,x,y,coun,dura)
	name = UnitName(casterID)
	
	if groupObjectBase[name] == nil then
		groupObjectBase[name] = {}
		groupObjectBase[name][87644] = {count = 0, icons ={}}
		groupObjectBase[name][57426] = {count = 0, icons ={}}
		groupObjectBase[name][87643] = {count = 0, icons ={}}
		groupObjectBase[name][87915] = {count = 0, icons ={}}
		groupObjectBase[name][92649] = {count = 0, icons ={}}
		groupObjectBase[name][92712] = {count = 0, icons ={}}
		groupObjectBase[name][92827] = {count = 0, icons ={}}
		groupObjectBase[name][66241] = {count = 0, icons ={}}
		groupObjectBase[name][29893] = {count = 0, icons ={}}
		groupObjectBase[name][122] = {count = 0, icons ={}} --Testing object, Remove later
	else
		if groupObjectBase[UnitName(casterID)][spellID].count == coun then
			return false
		end
	end
	groupObjectBase[UnitName(casterID)][spellID].count = groupObjectBase[UnitName(casterID)][spellID].count+1
	TableTracker:AddIconToMinimap(UnitName(casterID), spellID,tonumber(m), f, x, y, placeTable[spellID].Icon, groupObjectBase[UnitName(casterID)][spellID].count)
	TableTracker:ScheduleTimer("ObjectExpires",dura,{UnitName(casterName),spellID,groupObjectBase[UnitName(casterID)][spellID].count})
	if ACTIVE == false then
		return false
	end
	TableTracker:TTprint(placeTable[spellID].Name.." "..L["HAS_BEEN_PLACED"]..".  "..L["LOC_ADDED_MINIMAP"])
end

function TableTracker:OnCommReceived (prefix, mess, distr, sender)
	if prefix == "TableTracker" then
		parts = TableTracker:BreakUpAddonMess(mess)
		if parts[1] == "PlacementExact" then
			TableTracker:AddObjectFromMessage(tonumber(parts[2]), parts[7], parts[3],parts[4],parts[5],parts[6],tonumber(parts[8]), tonumber(parts[9]))
		end
	end
end
--Message 1:  Placement of object, exact position known
--PlacementExact~[Object ID]~Map~f~X~Y~Placer~count
--Message 2:  Placement of object, position roughly known.
--PlacementRough~[Object Name]~Map~Subzone~Center X~Center Y~Placer
--Message 3:  Object Coordinates Narrowed.