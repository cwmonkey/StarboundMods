require "/stats/effects/fu_armoreffects/setbonuses_common.lua"
setName="standard_issue_explorerset"

armorBonus={
	-- These have a "health drain" effect
	{stat = "aetherImmunity", amount = 1},
	{stat = "biomecoldImmunity", amount = 1},
	{stat = "biomeelectricImmunity", amount = 1},
	{stat = "biomeheatImmunity", amount = 1},
	{stat = "biomeradiationImmunity", amount = 1},
	{stat = "ffextremecoldImmunity", amount = 1},
	{stat = "ffextremeheatImmunity", amount = 1},
	{stat = "ffextremeradiationImmunity", amount = 1},
	{stat = "fujungleslowImmunity", amount = 1},
	{stat = "gasImmunity", amount = 1},
	{stat = "insanityImmunity", amount = 1},
	{stat = "lethalColdImmunity", amount = 1},
	{stat = "poisongasImmunity", amount = 1},
	{stat = "poisonStatusImmunity", amount = 1},
	{stat = "protoImmunity", amount = 1},
	{stat = "sandstormImmunity", amount = 1},
	{stat = "sulphuricImmunity", amount = 1},

	-- These do damage in some other way
	{stat = "beestingImmunity", amount = 1},
	{stat = "extremepressureProtection", amount = 1},
	{stat = "shadowgasImmunity", amount = 1},

	-- Require % protection
	{stat = "mentalProtection", amount = 0.8},

	-- Other
	{stat = "maxBreath", amount = 3600}
}

function init()
	setSEBonusInit(setName)
	effectHandlerList.armorBonusHandle=effect.addStatModifierGroup(armorBonus)
end

function update(dt)
	if not checkSetWorn(self.setBonusCheck) then
		effect.expire()
	end
end