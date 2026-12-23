//===========================================================================
//  Chaos Director - orchestrated neutral events (added)
//===========================================================================
function ChaosLogAdd takes string s returns nothing
    if chLogN < 600 then
        set chLogLine[chLogN] = s
        set chLogN = chLogN + 1
    endif
endfunction

function ChaosSay takes string s returns nothing
    call ChaosLogAdd(s)
    if chLog >= 1 then
        call DisplayTextToPlayer(GetLocalPlayer(), 0.0, 0.0, s)
    endif
endfunction

function ChaosDbg takes string s returns nothing
    call ChaosLogAdd(s)
    if chLog >= 2 then
        call DisplayTextToPlayer(GetLocalPlayer(), 0.0, 0.0, s)
    endif
endfunction

function ChaosT takes string en, string cz returns string
    if chLang == 1 then
        return cz
    endif
    return en
endfunction

function ChaosLogLabel takes nothing returns string
    if chLog == 0 then
        return ChaosT("Log: OFF", "Log: VYP")
    elseif chLog == 2 then
        return ChaosT("Log: Debug", "Log: Debug")
    endif
    return ChaosT("Log: Normal", "Log: Normál")
endfunction

function ChaosLogAdvance takes nothing returns nothing
    set chLog = chLog + 1
    if chLog > 2 then
        set chLog = 0
    endif
endfunction

function ChaosRevealSet takes boolean on returns nothing
    if chRevealR == null then
        return
    endif
    if on then
        if chFogAll == null then
            set chFogAll = CreateFogModifierRect(chCreator, FOG_OF_WAR_VISIBLE, chRevealR, false, false)
            call FogModifierStart(chFogAll)
        endif
    else
        if chFogAll != null then
            call FogModifierStop(chFogAll)
            call DestroyFogModifier(chFogAll)
            set chFogAll = null
        endif
    endif
endfunction

function ChaosRevealLabel takes nothing returns string
    if chReveal then
        return ChaosT("Reveal: ON", "Odhal: ANO")
    endif
    return ChaosT("Reveal: OFF", "Odhal: NE")
endfunction

function ChaosOnOff takes boolean b returns string
    if b then
        return ChaosT("ON", "ANO")
    endif
    return ChaosT("OFF", "NE")
endfunction

function ChaosLangLabel takes nothing returns string
    if chLang == 1 then
        return "Jazyk: CZ"
    endif
    return "Lang: EN"
endfunction

function ChaosEventShort takes integer e returns string
    if chLang == 1 then
        if e == 1 then
            return "Portal"
        elseif e == 2 then
            return "Inferno"
        elseif e == 3 then
            return "Karavana"
        elseif e == 4 then
            return "Tábor"
        elseif e == 5 then
            return "Oltář"
        elseif e == 6 then
            return "Drak"
        elseif e == 7 then
            return "Diablo"
        elseif e == 8 then
            return "Potyčka"
        elseif e == 9 then
            return "Duchové"
        elseif e == 10 then
            return "Tulák"
        elseif e == 11 then
            return "Draenej"
        elseif e == 13 then
            return "Goblini"
        endif
        return "Murloci"
    endif
    if e == 1 then
        return "Portal"
    elseif e == 2 then
        return "Inferno"
    elseif e == 3 then
        return "Caravan"
    elseif e == 4 then
        return "Camp"
    elseif e == 5 then
        return "Awaken"
    elseif e == 6 then
        return "Dragon"
    elseif e == 7 then
        return "Diablo"
    elseif e == 8 then
        return "Skirmish"
    elseif e == 9 then
        return "Ghosts"
    elseif e == 10 then
        return "Beast"
    elseif e == 11 then
        return "Draenei"
    elseif e == 13 then
        return "Goblins"
    endif
    return "Murlocs"
endfunction

function ChaosAutoLabel takes nothing returns string
    if chAutoState == 1 then
        return "Auto 3min"
    elseif chAutoState == 2 then
        return "Auto 2min"
    elseif chAutoState == 3 then
        return "Auto 90s"
    endif
    return ChaosT("Auto OFF", "Auto VYP")
endfunction

function ChaosPowerLabel takes integer e returns string
    return "Power: " + I2S(chPow[e]) + "%"
endfunction

function ChaosPowerAdvance takes integer e returns nothing
    if chPow[e] < 60 then
        set chPow[e] = 60
    elseif chPow[e] < 70 then
        set chPow[e] = 70
    elseif chPow[e] < 85 then
        set chPow[e] = 85
    elseif chPow[e] < 100 then
        set chPow[e] = 100
    else
        set chPow[e] = 50
    endif
endfunction

function ChaosTrigLabel takes nothing returns string
    if chCreatorOnly then
        return ChaosT("Host only", "Jen host")
    endif
    return ChaosT("Anyone", "Všichni")
endfunction

function ChaosElimLabel takes nothing returns string
    if chOnElim then
        return ChaosT("Elim: ON", "Pád: ANO")
    endif
    return ChaosT("Elim: OFF", "Pád: NE")
endfunction

function ChaosAutoAdvance takes nothing returns nothing
    set chAutoState = chAutoState + 1
    if chAutoState > 3 then
        set chAutoState = 0
    endif
    if chAutoState == 0 then
        set chAuto = false
    else
        set chAuto = true
        set chLevel = chAutoState
    endif
endfunction

function ChaosLevelSecs takes nothing returns integer
    if chLevel <= 1 then
        return 180
    elseif chLevel == 2 then
        return 120
    endif
    return 90
endfunction

function ChaosEventName takes integer e returns string
    if e == 1 then
        return ChaosT("Outland Portal", "Outlandský portál")
    elseif e == 2 then
        return ChaosT("Inferno", "Inferno")
    elseif e == 3 then
        return ChaosT("Merchant Caravan", "Kupecká karavana")
    elseif e == 4 then
        return ChaosT("Wanderers' Camp", "Tábor pocestných")
    elseif e == 5 then
        return ChaosT("Demon Awakening", "Probuzení démonů")
    elseif e == 6 then
        return ChaosT("Dragon Roost", "Dračí hnízdo")
    elseif e == 7 then
        return ChaosT("Lord of Terror", "Pán hrůzy")
    elseif e == 8 then
        return ChaosT("Skirmish", "Potyčka")
    elseif e == 9 then
        return ChaosT("Haunted Souls", "Prokleté duše")
    elseif e == 10 then
        return ChaosT("Roving Beast", "Toulavá příšera")
    elseif e == 11 then
        return ChaosT("Draenei Refuge", "Draenejské útočiště")
    elseif e == 12 then
        return ChaosT("Murloc Storm", "Bouře murloků")
    elseif e == 13 then
        return ChaosT("Goblin Raid", "Gobliní nájezd")
    endif
    return "?"
endfunction

function ChaosScale takes integer base, integer str returns integer
    if str <= 1 then
        if base > 1 then
            return base / 2
        endif
        return 1
    elseif str >= 3 then
        return (base * 3) / 2
    endif
    return base
endfunction

function ChaosStrOf takes integer e returns integer
    if chStr[e] > 0 then
        return chStr[e]
    endif
    return chEsc
endfunction

function ChaosStrLabel takes integer s returns string
    if s <= 0 then
        return "AUTO"
    endif
    return I2S(s)
endfunction

function ChaosDropAt takes real x, real y, integer id returns nothing
    call CreateItem(id, x + GetRandomReal(-55.0, 55.0), y + GetRandomReal(-55.0, 55.0))
endfunction

// true for a real player slot that is actually playing - excludes observers and
// the neutral slots, so loops can safely run over all 24 slots
function ChaosIsPlaying takes integer i returns boolean
    if GetPlayerSlotState(Player(i)) != PLAYER_SLOT_STATE_PLAYING then
        return false
    endif
    if GetPlayerController(Player(i)) == MAP_CONTROL_NEUTRAL then
        return false
    endif
    if IsPlayerObserver(Player(i)) then
        return false
    endif
    return true
endfunction

function ChaosGoldToAll takes integer amount returns nothing
    local integer i = 0
    loop
        exitwhen i > 23
        call SetPlayerState(Player(i), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(Player(i), PLAYER_STATE_RESOURCE_GOLD) + amount)
        set i = i + 1
    endloop
endfunction

function ChaosItemNamed takes nothing returns integer
    local integer n = GetRandomInt(0, 11)
    if n == 0 then
        return 'ofro'
    elseif n == 1 then
        return 'clfm'
    elseif n == 2 then
        return 'rde4'
    elseif n == 3 then
        return 'hval'
    elseif n == 4 then
        return 'mcou'
    elseif n == 5 then
        return 'spsh'
    elseif n == 6 then
        return 'bgst'
    elseif n == 7 then
        return 'ciri'
    elseif n == 8 then
        return 'belv'
    elseif n == 9 then
        return 'ajen'
    elseif n == 10 then
        return 'kpin'
    endif
    return 'rhth'
endfunction

function ChaosNamedCount takes integer e returns integer
    if ChaosStrOf(e) >= 3 then
        return 2
    endif
    return 1
endfunction

function ChaosDropNamed takes real x, real y, integer n returns nothing
    local integer i = 0
    loop
        exitwhen i >= n
        call CreateItem(ChaosItemNamed(), x + GetRandomReal(-75.0, 75.0), y + GetRandomReal(-75.0, 75.0))
        set i = i + 1
    endloop
endfunction

function ChaosCenterX takes nothing returns real
    local integer i = 0
    local integer n = 0
    local real c = 0.0
    loop
        exitwhen i > 23
        if ChaosIsPlaying(i) then
            set c = c + GetStartLocationX(GetPlayerStartLocation(Player(i)))
            set n = n + 1
        endif
        set i = i + 1
    endloop
    if n <= 0 then
        return 0.0
    endif
    return c / I2R(n)
endfunction

function ChaosCenterY takes nothing returns real
    local integer i = 0
    local integer n = 0
    local real c = 0.0
    loop
        exitwhen i > 23
        if ChaosIsPlaying(i) then
            set c = c + GetStartLocationY(GetPlayerStartLocation(Player(i)))
            set n = n + 1
        endif
        set i = i + 1
    endloop
    if n <= 0 then
        return 0.0
    endif
    return c / I2R(n)
endfunction

function ChaosMinY takes nothing returns real
    local integer i = 0
    local real m = 99999.0
    local real v
    loop
        exitwhen i > 23
        if ChaosIsPlaying(i) then
            set v = GetStartLocationY(GetPlayerStartLocation(Player(i)))
            if v < m then
                set m = v
            endif
        endif
        set i = i + 1
    endloop
    return m
endfunction

function ChaosMaxY takes nothing returns real
    local integer i = 0
    local real m = -99999.0
    local real v
    loop
        exitwhen i > 23
        if ChaosIsPlaying(i) then
            set v = GetStartLocationY(GetPlayerStartLocation(Player(i)))
            if v > m then
                set m = v
            endif
        endif
        set i = i + 1
    endloop
    return m
endfunction

function ChaosMinX takes nothing returns real
    local integer i = 0
    local real m = 99999.0
    local real v
    loop
        exitwhen i > 23
        if ChaosIsPlaying(i) then
            set v = GetStartLocationX(GetPlayerStartLocation(Player(i)))
            if v < m then
                set m = v
            endif
        endif
        set i = i + 1
    endloop
    return m
endfunction

function ChaosMaxX takes nothing returns real
    local integer i = 0
    local real m = -99999.0
    local real v
    loop
        exitwhen i > 23
        if ChaosIsPlaying(i) then
            set v = GetStartLocationX(GetPlayerStartLocation(Player(i)))
            if v > m then
                set m = v
            endif
        endif
        set i = i + 1
    endloop
    return m
endfunction

function ChaosFindFight takes nothing returns nothing
    local real minX = ChaosMinX()
    local real maxX = ChaosMaxX()
    local real minY = ChaosMinY()
    local real maxY = ChaosMaxY()
    local real cw = (maxX - minX) / 8.0
    local real ch = (maxY - minY) / 8.0
    local group g = CreateGroup()
    local unit u
    local integer i = 0
    local integer best = 0
    local integer idx
    local integer cx
    local integer cy
    local real x
    local real y
    set chPX = (minX + maxX) / 2.0
    set chPY = (minY + maxY) / 2.0
    if cw < 1.0 or ch < 1.0 then
        return
    endif
    loop
        exitwhen i > 63
        set chCell[i] = 0
        set i = i + 1
    endloop
    call GroupEnumUnitsInRect(g, Rect(minX, minY, maxX, maxY), null)
    loop
        set u = FirstOfGroup(g)
        exitwhen u == null
        call GroupRemoveUnit(g, u)
        if GetUnitTypeId(u) != 0 and not IsUnitType(u, UNIT_TYPE_STRUCTURE) then
            set x = GetUnitX(u)
            set y = GetUnitY(u)
            set cx = R2I((x - minX) / cw)
            set cy = R2I((y - minY) / ch)
            if cx < 0 then
                set cx = 0
            elseif cx > 7 then
                set cx = 7
            endif
            if cy < 0 then
                set cy = 0
            elseif cy > 7 then
                set cy = 7
            endif
            set idx = cy * 8 + cx
            set chCell[idx] = chCell[idx] + 1
        endif
    endloop
    call DestroyGroup(g)
    set g = null
    set u = null
    set i = 1
    set best = 0
    loop
        exitwhen i > 63
        if chCell[i] > chCell[best] then
            set best = i
        endif
        set i = i + 1
    endloop
    set cx = ModuloInteger(best, 8)
    set cy = (best - cx) / 8
    set chPX = minX + (I2R(cx) + 0.5) * cw
    set chPY = minY + (I2R(cy) + 0.5) * ch
endfunction

function ChaosRandX takes nothing returns real
    return GetStartLocationX(GetPlayerStartLocation(Player(GetRandomInt(0, 11))))
endfunction

function ChaosRandY takes nothing returns real
    return GetStartLocationY(GetPlayerStartLocation(Player(GetRandomInt(0, 11))))
endfunction

function ChaosNosleep takes unit u returns nothing
    if u == null then
        return
    endif
    call UnitWakeUp(u)
    call UnitAddSleep(u, false)
    call UnitAddSleepPerm(u, false)
endfunction

function ChaosNerf takes unit u, integer hp, integer dmg, real scale returns nothing
    call BlzSetUnitMaxHP(u, hp)
    call SetUnitLifeBJ(u, I2R(hp))
    call BlzSetUnitBaseDamage(u, dmg, 0)
    call BlzSetUnitDiceNumber(u, 1, 0)
    call BlzSetUnitDiceSides(u, 2, 0)
    call BlzSetUnitArmor(u, 0.0)
    if scale > 0.0 then
        call SetUnitScale(u, scale, scale, scale)
    endif
endfunction

function ChaosTint takes unit u, integer e returns nothing
    if u == null then
        return
    endif
    if e == 1 or e == 5 then
        call SetUnitVertexColor(u, 190, 255, 190, 255)
    elseif e == 2 then
        call SetUnitVertexColor(u, 255, 205, 170, 255)
    elseif e == 3 then
        call SetUnitVertexColor(u, 240, 225, 200, 255)
    elseif e == 4 then
        call SetUnitVertexColor(u, 255, 240, 205, 255)
    elseif e == 6 then
        call SetUnitVertexColor(u, 255, 195, 185, 255)
    elseif e == 7 then
        call SetUnitVertexColor(u, 225, 205, 205, 255)
    elseif e == 9 then
        call SetUnitVertexColor(u, 205, 225, 255, 255)
    elseif e == 11 then
        call SetUnitVertexColor(u, 215, 230, 255, 255)
    elseif e == 12 then
        call SetUnitVertexColor(u, 205, 235, 195, 255)
    endif
endfunction

function ChaosDefaultPower takes integer e returns integer
    if e == 2 or e == 12 or e == 13 then
        return 55
    elseif e == 1 or e == 3 or e == 5 or e == 6 or e == 9 then
        return 75
    elseif e == 7 or e == 8 then
        return 100
    elseif e == 10 then
        return 90
    endif
    return 70
endfunction

function ChaosAlive takes unit u returns boolean
    if u == null then
        return false
    endif
    return GetUnitState(u, UNIT_STATE_LIFE) > 0.0
endfunction

function ChaosApplyPower takes unit u, integer e returns nothing
    local integer s
    local real a
    local integer pw = chPow[e]
    if u == null then
        return
    endif
    set chStatUnits = chStatUnits + 1
    call ChaosTint(u, e)
    if pw >= 100 then
        return
    endif
    if pw <= 0 then
        return
    endif
    call BlzSetUnitMaxHP(u, (BlzGetUnitMaxHP(u) * pw) / 100)
    call SetUnitLifeBJ(u, GetUnitState(u, UNIT_STATE_MAX_LIFE))
    call BlzSetUnitBaseDamage(u, (BlzGetUnitBaseDamage(u, 0) * pw) / 100, 0)
    set s = BlzGetUnitDiceSides(u, 0)
    if s > 0 then
        call BlzSetUnitDiceSides(u, (s * pw) / 100 + 1, 0)
    endif
    set a = BlzGetUnitArmor(u)
    call BlzSetUnitArmor(u, (a * I2R(pw)) / 100.0)
endfunction

function ChaosNightOn takes nothing returns nothing
    if chNightOn then
        return
    endif
    set chNightOn = true
    set chNightTime = GetTimeOfDay()
    call SetTimeOfDay(0.0)
    call SuspendTimeOfDay(true)
    call EnableCreepSleepBJ(false)
endfunction

function ChaosNightOff takes nothing returns nothing
    if not chNightOn then
        return
    endif
    set chNightOn = false
    call SuspendTimeOfDay(false)
    call SetTimeOfDay(chNightTime)
    call EnableCreepSleepBJ(true)
endfunction

function ChaosBusyEnd takes nothing returns nothing
    set chBusy = false
    call PauseTimer(chT12)
endfunction

function ChaosBusyFor takes integer e returns integer
    if e == 12 then
        return 40
    elseif e == 10 then
        return 180
    elseif e == 8 then
        return 300
    elseif e == 1 then
        return 180
    elseif e == 9 then
        return 180
    elseif e == 2 then
        return 120
    elseif e == 3 then
        return 90
    elseif e == 7 then
        return 90
    elseif e == 13 then
        return 60
    endif
    return 30
endfunction

function ChaosOffscreen takes real x, real y, real dist returns nothing
    local real ang = GetRandomReal(0.0, 6.283185)
    set chOffX = x + dist * Cos(ang)
    set chOffY = y + dist * Sin(ang)
    if chOffX < ChaosMinX() + 400.0 then
        set chOffX = ChaosMinX() + 400.0
    endif
    if chOffX > ChaosMaxX() - 400.0 then
        set chOffX = ChaosMaxX() - 400.0
    endif
    if chOffY < ChaosMinY() + 400.0 then
        set chOffY = ChaosMinY() + 400.0
    endif
    if chOffY > ChaosMaxY() - 400.0 then
        set chOffY = ChaosMaxY() - 400.0
    endif
endfunction

function ChaosPlayers takes nothing returns integer
    local integer i = 0
    local integer n = 0
    loop
        exitwhen i > 23
        if ChaosIsPlaying(i) then
            if not IsPlayerObserver(Player(i)) then
                set n = n + 1
            endif
        endif
        set i = i + 1
    endloop
    return n
endfunction

function ChaosPace takes integer st returns integer
    local integer n = ChaosPlayers()
    if st < 1 then
        set st = 1
    endif
    return n + (n * (st - 1)) / 2
endfunction

function ChaosWildX takes nothing returns real
    local real a = ChaosMinX() + 900.0
    local real b = ChaosMaxX() - 900.0
    if b <= a then
        return ChaosCenterX()
    endif
    return GetRandomReal(a, b)
endfunction

function ChaosWildY takes nothing returns real
    local real a = ChaosMinY() + 900.0
    local real b = ChaosMaxY() - 900.0
    if b <= a then
        return ChaosCenterY()
    endif
    return GetRandomReal(a, b)
endfunction

//---------------------------------------------------------------------------
//  Event 1: Outland Portal (demon gates + escalating waves)
//---------------------------------------------------------------------------
function ChaosPortUnit takes integer w returns integer
    if w < 4 then
        return 'nfel'
    elseif w < 8 then
        return 'nfgu'
    elseif w < 12 then
        return 'nfgb'
    endif
    return 'nvdw'
endfunction

function ChaosPortElite takes integer w returns integer
    if w < 6 then
        return 'nvdw'
    elseif w < 12 then
        return 'nbal'
    endif
    return 'ninf'
endfunction

function ChaosGatesAlive takes nothing returns integer
    local integer i = 0
    local integer n = 0
    loop
        exitwhen i > 2
        if chGate[i] != null and GetUnitTypeId(chGate[i]) != 0 then
            set n = n + 1
        endif
        set i = i + 1
    endloop
    return n
endfunction

function ChaosPortalTick takes nothing returns nothing
    local integer i = 0
    local integer k = 0
    local integer n = 0
    local unit g
    local unit u
    local real px
    local real py
    if ChaosGatesAlive() == 0 then
        call PauseTimer(chT1)
        set chBusy = false
        call ChaosSay(ChaosT("|cff00ff00The gates are closed, and the Outland is shut once more.|r", "|cff00ff00Brány jsou zavřené a Outland je opět uzavřen.|r"))
        return
    endif
    set chWave = chWave + 1
    loop
        exitwhen i > 2
        set g = chGate[i]
        if g != null and GetUnitTypeId(g) != 0 then
            set px = GetUnitX(g)
            set py = GetUnitY(g)
            set n = ChaosScale(2 + chWave / 2, ChaosStrOf(1))
            set k = 0
            loop
                exitwhen k >= n
                set u = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), ChaosPortUnit(chWave), px + GetRandomReal(-260.0, 260.0), py + GetRandomReal(-260.0, 260.0), GetRandomReal(0.0, 360.0))
                call ChaosNosleep(u)
                call ChaosApplyPower(u, 1)
                call IssuePointOrder(u, "attack", ChaosRandX(), ChaosRandY())
                set u = null
                set k = k + 1
            endloop
            set k = chWave - (chWave / 3) * 3
            if k == 0 then
                set u = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), ChaosPortElite(chWave), px + GetRandomReal(-200.0, 200.0), py + GetRandomReal(-200.0, 200.0), GetRandomReal(0.0, 360.0))
                call ChaosNosleep(u)
                call ChaosApplyPower(u, 1)
                call IssuePointOrder(u, "attack", ChaosRandX(), ChaosRandY())
                set u = null
            endif
        endif
        set i = i + 1
    endloop
    call ChaosSay(ChaosT("|cffff4040The gates belch forth another brood (wave ", "|cffff4040Brány vyvrhují další vrh (vlna ") + I2S(chWave) + ").|r")
    if chWave >= 10 + 5 * ChaosStrOf(1) then
        call PauseTimer(chT1)
        set chBusy = false
        call ChaosSay(ChaosT("|cff00ff00The gates dim and shut of their own accord.|r", "|cff00ff00Brány samy slábnou a zavírají se.|r"))
    endif
endfunction

function ChaosPingAdd takes unit u, real x, real y, integer r, integer g, integer b returns nothing
    if chPingN >= 8 then
        return
    endif
    set chPingU[chPingN] = u
    set chPingX[chPingN] = x
    set chPingY[chPingN] = y
    set chPingR[chPingN] = r
    set chPingG[chPingN] = g
    set chPingB[chPingN] = b
    set chPingN = chPingN + 1
    call PingMinimapEx(x, y, 6.0, r, g, b, false)
endfunction

function ChaosPingClear takes nothing returns nothing
    set chPingN = 0
endfunction

// re-ping every event's location; tracked units are followed until they die
function ChaosPingTick takes nothing returns nothing
    local integer i = 0
    local boolean ok
    loop
        exitwhen i >= chPingN
        set ok = true
        if chPingU[i] != null then
            if GetUnitTypeId(chPingU[i]) != 0 then
                set chPingX[i] = GetUnitX(chPingU[i])
                set chPingY[i] = GetUnitY(chPingU[i])
            else
                set chPingU[i] = null
                set ok = false
            endif
        endif
        if ok then
            call PingMinimapEx(chPingX[i], chPingY[i], 6.0, chPingR[i], chPingG[i], chPingB[i], false)
        endif
        set i = i + 1
    endloop
endfunction

function ChaosStartPortal takes nothing returns nothing
    local real cx = ChaosCenterX()
    local real cy = ChaosCenterY()
    set chGate[0] = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), 'ndmg', cx, cy, 270.0)
    call ChaosNosleep(chGate[0])
    call ChaosApplyPower(chGate[0], 1)
    set chGate[1] = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), 'ndmg', cx + 900.0, cy + 900.0, 270.0)
    call ChaosNosleep(chGate[1])
    call ChaosApplyPower(chGate[1], 1)
    set chGate[2] = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), 'ndmg', cx - 900.0, cy - 900.0, 270.0)
    call ChaosNosleep(chGate[2])
    call ChaosApplyPower(chGate[2], 1)
    call TriggerRegisterUnitEvent(chTrigDeath, chGate[0], EVENT_UNIT_DEATH)
    call TriggerRegisterUnitEvent(chTrigDeath, chGate[1], EVENT_UNIT_DEATH)
    call TriggerRegisterUnitEvent(chTrigDeath, chGate[2], EVENT_UNIT_DEATH)
    set chWave = 0
    set chBusy = true
    call ChaosSay(ChaosT("|cffff4040EVENT: The Outland reopens - three demon gates stand open at the world's heart.|r", "|cffff4040UDÁLOST: Outland se otevírá - v srdci světa stojí tři brány démonů.|r"))
    call TimerStart(chT1, 40.0, true, function ChaosPortalTick)
endfunction

//---------------------------------------------------------------------------
//  Event 2: Demon Storm (warlocks summon infernals onto bases/expos)
//---------------------------------------------------------------------------
function ChaosGoldPick takes nothing returns nothing
    local group g = GetUnitsOfTypeIdAll('ngol')
    local integer n = CountUnitsInGroup(g)
    local integer pick = 0
    local integer i = 0
    local unit u
    if n == 0 then
        set chPX = ChaosRandX()
        set chPY = ChaosRandY()
    else
        set pick = GetRandomInt(0, n - 1)
        loop
            set u = FirstOfGroup(g)
            exitwhen u == null
            if i == pick then
                set chPX = GetUnitX(u)
                set chPY = GetUnitY(u)
            endif
            call GroupRemoveUnit(g, u)
            set i = i + 1
        endloop
        set u = null
    endif
    call DestroyGroup(g)
    set g = null
endfunction

function ChaosInfernalsSweep takes nothing returns nothing
    local group g = GetUnitsOfTypeIdAll('ninf')
    local unit u
    loop
        set u = FirstOfGroup(g)
        exitwhen u == null
        call GroupRemoveUnit(g, u)
        if GetUnitTypeId(u) != 0 then
            if GetOwningPlayer(u) == Player(PLAYER_NEUTRAL_AGGRESSIVE) then
                if GetUnitUserData(u) == 0 then
                    call SetUnitUserData(u, 1)
                    call ChaosNosleep(u)
                    call ChaosApplyPower(u, 2)
                endif
            endif
        endif
    endloop
    call DestroyGroup(g)
    set g = null
    set u = null
endfunction

function ChaosStormEnd takes nothing returns nothing
    call PauseTimer(chT2)
    call PauseTimer(chT10)
    call ChaosInfernalsSweep()
    call ChaosBusyEnd()
    if chWeather != null then
        call RemoveWeatherEffect(chWeather)
        set chWeather = null
    endif
    call ChaosSay(ChaosT("|cff00ff00The storm spends itself and passes.|r", "|cff00ff00Bouře se vyčerpá a přejde.|r"))
endfunction

// Drop an Infernal the way a Dreadlord does: a meteor falls and lands.
// AUin is point-target; its order id is dreadlordinferno (852224).
// scale any infernal the meteors dropped. A summoned unit is owned by the
// summoner, so the mod's (neutral hostile) are the ones to fix - a bot's own
// Dreadlord infernal belongs to that bot. A user-data flag marks the ones
// already handled, so this never depends on the numbers (the Power knob moves
// the scaled HP, so an HP threshold would re-scale forever).


function ChaosMeteor takes real x, real y returns nothing
    local unit c = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), 'hsor', x, y, 0.0)
    if c == null then
        return
    endif
    call UnitRemoveAbility(c, 'Amov')
    call UnitAddAbility(c, 'Aloc')
    call SetUnitManaBJ(c, 1000.0)
    call UnitAddAbility(c, 'AUin')
    call SetUnitAbilityLevel(c, 'AUin', 3)
    call TriggerRegisterUnitEvent(chTrigSummon, c, EVENT_UNIT_SUMMON)
    call IssuePointOrderById(c, 852224, x, y)
    call UnitApplyTimedLife(c, 'BTLF', 6.0)
    set c = null
endfunction

// Fires only on *our* meteor dummy, so a player's own Dreadlord Infernal is
// untouched. The ability summons at full strength; put it back on budget.
function ChaosMeteorLanded takes nothing returns nothing
    local unit u = GetSummonedUnit()
    if u == null then
        return
    endif
    if GetUnitTypeId(u) == 'ninf' then
        call ChaosNosleep(u)
        call ChaosApplyPower(u, 2)
    endif
    set u = null
endfunction

function ChaosStormTick takes nothing returns nothing
    local integer i = 0
    local integer k
    local integer later
    set chCount = chCount + 1
    set later = 1 + ChaosStrOf(2)
    // the roaming ones arrive as a rising tide, then the sky clears
    set k = chStormWild / later
    if ModuloInteger(chStormWild, later) >= chCount then
        set k = k + 1
    endif
    loop
        exitwhen i >= k
        call ChaosMeteor(ChaosWildX(), ChaosWildY())
        set i = i + 1
    endloop
    if chCount >= later then
        call ChaosStormEnd()
    endif
endfunction

// a mine is "active" when a worker of a playing player is right beside it. That
// is what makes the targeting legible: it shoots what is being worked.
function ChaosMineActive takes integer i returns boolean
    local group g = CreateGroup()
    local unit u
    local real x
    local real y
    local boolean active = false
    set x = GetUnitX(chMineUnit[i])
    set y = GetUnitY(chMineUnit[i])
    call GroupEnumUnitsInRange(g, x, y, 900.0, null)
    loop
        set u = FirstOfGroup(g)
        exitwhen u == null
        call GroupRemoveUnit(g, u)
        if GetUnitTypeId(u) != 0 then
            if IsUnitType(u, UNIT_TYPE_PEON) then
                if GetPlayerSlotState(GetOwningPlayer(u)) == PLAYER_SLOT_STATE_PLAYING then
                    set active = true
                endif
            endif
        endif
    endloop
    call DestroyGroup(g)
    set g = null
    set u = null
    return active
endfunction

// an infernal on every gold mine someone is actually working, wherever it is -
// no cap and no main-base exclusion
function ChaosInfernoMines takes nothing returns nothing
    local integer i = 0
    loop
        exitwhen i >= chMineN
        if ChaosMineActive(i) then
            call ChaosMeteor(GetUnitX(chMineUnit[i]), GetUnitY(chMineUnit[i]))
        endif
        set i = i + 1
    endloop
endfunction

function ChaosStartStorm takes nothing returns nothing
    local real cx = ChaosCenterX()
    local real cy = ChaosCenterY()
    local integer i = 0
    local real bx
    local real by
    set chStormPaid = false
    set chStormWild = ChaosPace(ChaosStrOf(2))
    // no warlocks any more: every camp simply takes an infernal, right now
    loop
        exitwhen i > 23
        if ChaosIsPlaying(i) then
            if GetPlayerStartLocation(Player(i)) >= 0 then
                set bx = GetStartLocationX(GetPlayerStartLocation(Player(i)))
                set by = GetStartLocationY(GetPlayerStartLocation(Player(i)))
                call ChaosMeteor(bx + GetRandomReal(-650.0, 650.0), by + GetRandomReal(-650.0, 650.0))
            endif
        endif
        set i = i + 1
    endloop
    // and on the expansions the winning side has quietly taken
    call ChaosInfernoMines()
    if chWeather == null then
        set chWeather = AddWeatherEffect(Rect(cx - 6000.0, cy - 6000.0, cx + 6000.0, cy + 6000.0), 'RAhr')
        call EnableWeatherEffect(chWeather, true)
    endif
    set chCount = 0
    set chBusy = true
    call ChaosInfernalsSweep()
    call TimerStart(chT10, 1.0, true, function ChaosInfernalsSweep)
    call ChaosSay(ChaosT("|cffbbbbffIt's raining fire. I repeat - it's raining, but it rains fire. Tonight will be mild weather, with occasional rain of infernal fire.|r", "|cffbbbbffPrší oheň. Opakuji - prší, ale prší oheň. Dnes večer bude mírné počasí, místy déšť infernálního ohně.|r"))
    call TimerStart(chT2, 8.0, true, function ChaosStormTick)
endfunction

//---------------------------------------------------------------------------
//  Event 3: Royal Caravan (retreating army crosses the map; kill the royal for loot)
//---------------------------------------------------------------------------
function ChaosWalkable takes real x, real y returns boolean
    return not IsTerrainPathable(x, y, PATHING_TYPE_WALKABILITY)
endfunction

// centre plus four points, so a camp's footprint lands on dry land
function ChaosWalkClear takes real x, real y, real r returns boolean
    if not ChaosWalkable(x, y) then
        return false
    endif
    if not ChaosWalkable(x + r, y) then
        return false
    endif
    if not ChaosWalkable(x - r, y) then
        return false
    endif
    if not ChaosWalkable(x, y + r) then
        return false
    endif
    return ChaosWalkable(x, y - r)
endfunction

// distance from a point to the nearest player start
function ChaosBaseDist takes real x, real y returns real
    local integer i = 0
    local integer sl
    local real dx
    local real dy
    local real d
    local real best = 999999.0
    loop
        exitwhen i > 23
        if ChaosIsPlaying(i) then
            set sl = GetPlayerStartLocation(Player(i))
            if sl >= 0 then
                set dx = GetStartLocationX(sl) - x
                set dy = GetStartLocationY(sl) - y
                set d = dx * dx + dy * dy
                if d < best then
                    set best = d
                endif
            endif
        endif
        set i = i + 1
    endloop
    return SquareRoot(best)
endfunction

// smallest base distance at any of 13 samples along a line
function ChaosLineBaseDist takes real sx, real sy, real tx, real ty returns real
    local integer k = 0
    local real f
    local real d
    local real best = 999999.0
    loop
        exitwhen k > 12
        set f = I2R(k) / 12.0
        set d = ChaosBaseDist(sx + (tx - sx) * f, sy + (ty - sy) * f)
        if d < best then
            set best = d
        endif
        set k = k + 1
    endloop
    return best
endfunction

// choose the map-crossing route that stays furthest from every base,
// then slide both ends inward onto dry, camp-sized ground.
function ChaosCaravanRoute takes nothing returns nothing
    local real x0 = GetCameraBoundMinX() + 600.0
    local real x1 = GetCameraBoundMaxX() - 600.0
    local real y0 = GetCameraBoundMinY() + 600.0
    local real y1 = GetCameraBoundMaxY() - 600.0
    local real cx = (x0 + x1) / 2.0
    local real cy = (y0 + y1) / 2.0
    local real ax = x0
    local real ay = cy
    local real zx = x1
    local real zy = cy
    local real best = -1.0
    local real d
    local real f
    set d = ChaosLineBaseDist(x0, cy, x1, cy)
    if d > best then
        set best = d
        set ax = x0
        set ay = cy
        set zx = x1
        set zy = cy
    endif
    set d = ChaosLineBaseDist(cx, y0, cx, y1)
    if d > best then
        set best = d
        set ax = cx
        set ay = y0
        set zx = cx
        set zy = y1
    endif
    set d = ChaosLineBaseDist(x0, y0, x1, y1)
    if d > best then
        set best = d
        set ax = x0
        set ay = y0
        set zx = x1
        set zy = y1
    endif
    set d = ChaosLineBaseDist(x0, y1, x1, y0)
    if d > best then
        set best = d
        set ax = x0
        set ay = y1
        set zx = x1
        set zy = y0
    endif
    set chCaravanSX = cx
    set chCaravanSY = cy
    set chCaravanTX = cx
    set chCaravanTY = cy
    set f = 0.08
    loop
        exitwhen f > 0.75
        if ChaosWalkClear(ax + (zx - ax) * f, ay + (zy - ay) * f, 300.0) then
            set chCaravanSX = ax + (zx - ax) * f
            set chCaravanSY = ay + (zy - ay) * f
            set f = 2.0
        else
            set f = f + 0.05
        endif
    endloop
    set f = 0.08
    loop
        exitwhen f > 0.75
        if ChaosWalkClear(zx + (ax - zx) * f, zy + (ay - zy) * f, 300.0) then
            set chCaravanTX = zx + (ax - zx) * f
            set chCaravanTY = zy + (ay - zy) * f
            set f = 2.0
        else
            set f = f + 0.05
        endif
    endloop
endfunction

// The escort marches, it does not attack-move: a neutral caravan crossing the
// land should not peel off to raid whatever base its road passes. It still
// fights back if someone jumps it.
function ChaosNewGroup takes nothing returns integer
    set chCampSeq = chCampSeq + 1
    return chCampSeq
endfunction

function ChaosPeaceAdd takes unit u, integer cid returns nothing
    local integer i = 0
    if u == null then
        return
    endif
    set chStatUnits = chStatUnits + 1
    loop
        exitwhen i > 63
        if chPeace[i] == null then
            set chPeace[i] = u
            set chPeaceCamp[i] = cid
            call TriggerRegisterUnitEvent(chTrigDmg, u, EVENT_UNIT_DAMAGED)
            return
        endif
        set i = i + 1
    endloop
endfunction

function ChaosCaravanOrder takes unit u returns nothing
    call SetUnitMoveSpeed(u, 140.0)
    call IssuePointOrder(u, "move", chCaravanTX, chCaravanTY)
endfunction

function ChaosMuleOrder takes unit u returns nothing
    call SetUnitMoveSpeed(u, 140.0)
    call IssuePointOrder(u, "move", chCaravanTX, chCaravanTY)
endfunction

// once the caravan reaches its far road it leaves the land instead of
// marching off the edge of the world and living there forever
function ChaosCaravanClear takes nothing returns nothing
    local integer i = 0
    // drop this caravan's peace entries so the table does not fill up over a game
    loop
        exitwhen i > 63
        if chPeace[i] != null and chPeaceCamp[i] == chCaravanCid then
            set chPeace[i] = null
        endif
        set i = i + 1
    endloop
    set i = 0
    loop
        exitwhen i >= chCaravanN
        if chCaravan[i] != null and GetUnitTypeId(chCaravan[i]) != 0 then
            call RemoveUnit(chCaravan[i])
        endif
        set chCaravan[i] = null
        set i = i + 1
    endloop
    set i = 0
    loop
        exitwhen i >= chMuleN
        if chMule[i] != null and GetUnitTypeId(chMule[i]) != 0 then
            call RemoveUnit(chMule[i])
        endif
        set chMule[i] = null
        set i = i + 1
    endloop
    set chCaravanN = 0
    set chMuleN = 0
    call PauseTimer(chT18)
endfunction

function ChaosCaravanTick takes nothing returns nothing
    local integer i = 0
    local boolean any = false
    local boolean mules = false
    local real dx
    local real dy
    loop
        exitwhen i >= chCaravanN
        if ChaosAlive(chCaravan[i]) then
            call ChaosCaravanOrder(chCaravan[i])
            set any = true
        endif
        set i = i + 1
    endloop
    set i = 0
    loop
        exitwhen i >= chMuleN
        if ChaosAlive(chMule[i]) then
            call ChaosMuleOrder(chMule[i])
            set any = true
            set mules = true
        endif
        set i = i + 1
    endloop
    // a wide margin from the far road: the caravan is gone before any edge
    set i = 0
    loop
        exitwhen i >= chMuleN
        if ChaosAlive(chMule[i]) then
            set dx = GetUnitX(chMule[i]) - chCaravanTX
            set dy = GetUnitY(chMule[i]) - chCaravanTY
            if dx * dx + dy * dy < 810000.0 then
                call ChaosCaravanClear()
                call ChaosSay(ChaosT("|cffffcc00The caravan reaches the far road and passes out of the land.|r", "|cffffcc00Karavana dosáhla vzdálené cesty a mizí z krajiny.|r"))
                return
            endif
        endif
        set i = i + 1
    endloop
    // if the cargo is gone, the escort does not linger at the far road either
    if not mules then
        set i = 0
        loop
            exitwhen i >= chCaravanN
            if ChaosAlive(chCaravan[i]) then
                set dx = GetUnitX(chCaravan[i]) - chCaravanTX
                set dy = GetUnitY(chCaravan[i]) - chCaravanTY
                if dx * dx + dy * dy < 810000.0 then
                    call ChaosCaravanClear()
                    return
                endif
            endif
            set i = i + 1
        endloop
    endif
    if not any then
        call PauseTimer(chT18)
    endif
endfunction

function ChaosIsMule takes unit u returns boolean
    local integer i = 0
    loop
        exitwhen i >= chMuleN
        if chMule[i] == u then
            return true
        endif
        set i = i + 1
    endloop
    return false
endfunction

function ChaosMuleReward takes unit m returns nothing
    local real x = GetUnitX(m)
    local real y = GetUnitY(m)
    local unit k = GetKillingUnitBJ()
    local integer left = 0
    local integer i = 0
    call ChaosDropNamed(x, y, ChaosNamedCount(3))
    if k != null then
        call SetPlayerState(GetOwningPlayer(k), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(GetOwningPlayer(k), PLAYER_STATE_RESOURCE_GOLD) + 90)
    endif
    loop
        exitwhen i >= chMuleN
        if ChaosAlive(chMule[i]) then
            set left = left + 1
        endif
        set i = i + 1
    endloop
    if left > 0 then
        call ChaosSay(ChaosT("|cffffcc00A pack mule is cut down, and its cargo spills.|r", "|cffffcc00Soumarská mulice padla a její náklad se vysypal.|r"))
    elseif k != null then
        call ChaosSay(ChaosT("|cffffcc00The caravan is stripped bare - the last of the treasure goes to ", "|cffffcc00Karavana je obrána do dna - poslední z pokladu dostává ") + GetPlayerName(GetOwningPlayer(k)) + ".|r")
    else
        call ChaosSay(ChaosT("|cffffcc00The caravan is stripped bare, and the treasure scatters.|r", "|cffffcc00Karavana je obrána do dna a poklad se rozptýlil.|r"))
    endif
    set k = null
endfunction

function ChaosStartCaravan takes nothing returns nothing
    local integer i = 0
    local real cx
    local real by
    local real dx
    local real dy
    local real len
    local real px
    local real py
    local real dep
    local real lat
    local integer cid
    local integer knights
    local unit u
    set knights = ChaosScale(4, ChaosStrOf(3))
    if knights > 4 then
        set knights = 4
    endif
    set cid = ChaosNewGroup()
    set chCaravanCid = cid
    call ChaosCaravanRoute()
    set cx = chCaravanSX
    set by = chCaravanSY
    set chCaravanN = 0
    set chMuleN = 0
    // march axis - so the escort forms up ahead of and behind the mules
    set dx = chCaravanTX - cx
    set dy = chCaravanTY - by
    set len = SquareRoot(dx * dx + dy * dy)
    if len < 1.0 then
        set dx = 1.0
        set dy = 0.0
    else
        set dx = dx / len
        set dy = dy / len
    endif
    set px = -dy
    set py = dx
    // knights | caravan | knights: half a vanguard ahead of the mules, half a
    // rearguard behind, all in a tight two-lane box around them
    loop
        exitwhen i >= knights
        if ModuloInteger(i, 2) == 0 then
            set dep = 260.0
        else
            set dep = -260.0
        endif
        if ModuloInteger(i / 2, 2) == 0 then
            set lat = 80.0
        else
            set lat = -80.0
        endif
        set u = CreateUnit(Player(PLAYER_NEUTRAL_PASSIVE), 'hkni', cx + dx * dep + px * lat, by + dy * dep + py * lat, 90.0)
        call ChaosNosleep(u)
        call ChaosPeaceAdd(u, cid)
        call ChaosApplyPower(u, 3)
        call BlzSetUnitMaxHP(u, BlzGetUnitMaxHP(u) * 2)
        call SetUnitLifeBJ(u, GetUnitState(u, UNIT_STATE_MAX_LIFE))
        call BlzSetUnitBaseDamage(u, BlzGetUnitBaseDamage(u, 0) * 2, 0)
        call ChaosCaravanOrder(u)
        set chCaravan[chCaravanN] = u
        set chCaravanN = chCaravanN + 1
        set u = null
        set i = i + 1
    endloop
    set i = 0
    loop
        exitwhen i >= 3
        // the mules ride in a tight centre column, inside the escort box
        set dep = I2R(i - 1) * 60.0
        set lat = 0.0
        set u = CreateUnit(Player(PLAYER_NEUTRAL_PASSIVE), 'hrdh', cx + dx * dep + px * lat, by + dy * dep + py * lat, 90.0)
        call ChaosNosleep(u)
        call ChaosPeaceAdd(u, cid)
        call BlzSetUnitName(u, ChaosT("pack mule", "soumarská mulice"))
        call BlzSetUnitMaxHP(u, 1200 + 800 * ChaosStrOf(3))
        call SetUnitLifeBJ(u, GetUnitState(u, UNIT_STATE_MAX_LIFE))
        call ChaosMuleOrder(u)
        call TriggerRegisterUnitEvent(chTrigDeath, u, EVENT_UNIT_DEATH)
        set chMule[chMuleN] = u
        set chMuleN = chMuleN + 1
        call ChaosPingAdd(u, 0.0, 0.0, 255, 204, 0)
        set u = null
        set i = i + 1
    endloop
    call TimerStart(chT18, 10.0, true, function ChaosCaravanTick)
    call ChaosSay(ChaosT("|cffffcc00EVENT: A merchant caravan crosses the land, its goods under mercenary guard.|r", "|cffffcc00UDÁLOST: Zemí prochází kupecká karavana, její zboží pod ochranou žoldnéřů.|r"))
endfunction

//---------------------------------------------------------------------------
//  Event 4: Wanderers Camp (a pool of peaceful camps, each with its own ground buff)
//---------------------------------------------------------------------------


function ChaosCampFlip takes unit t returns nothing
    local integer i = 0
    local integer cid = 0
    loop
        exitwhen i > 63
        if chPeace[i] == t then
            set cid = chPeaceCamp[i]
            set i = 100
        endif
        set i = i + 1
    endloop
    if cid == 0 then
        return
    endif
    set i = 0
    loop
        exitwhen i > 63
        if chPeace[i] != null and chPeaceCamp[i] == cid then
            if GetUnitTypeId(chPeace[i]) != 0 then
                call SetUnitOwner(chPeace[i], Player(PLAYER_NEUTRAL_AGGRESSIVE), true)
                call SetUnitAcquireRange(chPeace[i], 600.0)
            endif
            set chPeace[i] = null
        endif
        set i = i + 1
    endloop
endfunction

function ChaosBless takes unit target, integer abil, string ord, integer dummy, boolean area returns nothing
    local unit c
    if target == null then
        return
    endif
    set c = CreateUnit(GetOwningPlayer(target), dummy, GetUnitX(target), GetUnitY(target), 0.0)
    if c == null then
        return
    endif
    call ShowUnit(c, false)
    call UnitAddAbility(c, 'Aloc')
    call SetUnitManaBJ(c, 1000.0)
    call UnitAddAbility(c, abil)
    call SetUnitAbilityLevel(c, abil, 1)
    if area then
        call IssueImmediateOrder(c, ord)
    else
        call IssueTargetOrder(c, ord, target)
    endif
    call UnitApplyTimedLife(c, 'BTLF', 3.0)
    set c = null
endfunction

function ChaosCampScan takes nothing returns nothing
    local group g = CreateGroup()
    local unit u
    set chCampN = 0
    set chMineN = 0
    call GroupEnumUnitsOfPlayer(g, Player(PLAYER_NEUTRAL_AGGRESSIVE), null)
    loop
        set u = FirstOfGroup(g)
        exitwhen u == null
        call GroupRemoveUnit(g, u)
        if GetUnitTypeId(u) != 0 then
            if chCampN < 256 then
                set chCampX[chCampN] = GetUnitX(u)
                set chCampY[chCampN] = GetUnitY(u)
                set chCampN = chCampN + 1
            endif
        endif
    endloop
    call GroupClear(g)
    call GroupEnumUnitsOfPlayer(g, Player(PLAYER_NEUTRAL_PASSIVE), null)
    loop
        set u = FirstOfGroup(g)
        exitwhen u == null
        call GroupRemoveUnit(g, u)
        if GetUnitTypeId(u) == 'ngol' or GetUnitTypeId(u) == 'ugol' then
            if chMineN < 32 then
                set chMineUnit[chMineN] = u
                set chMineX[chMineN] = GetUnitX(u)
                set chMineY[chMineN] = GetUnitY(u)
                // no max-gold getter exists; at 0s the mine is full, so its
                // starting amount stands in for its maximum
                set chMineMax[chMineN] = GetResourceAmount(u)
                set chMineN = chMineN + 1
            endif
        endif
    endloop
    call DestroyGroup(g)
    set g = null
    set u = null
endfunction

function ChaosCampBusy takes real x, real y, real r returns boolean
    local group g = CreateGroup()
    local unit u
    local integer i = 0
    local boolean busy = false
    local real dx
    local real dy
    local real rr = r * r
    call GroupEnumUnitsOfPlayer(g, Player(PLAYER_NEUTRAL_AGGRESSIVE), null)
    loop
        set u = FirstOfGroup(g)
        exitwhen u == null
        call GroupRemoveUnit(g, u)
        if GetUnitTypeId(u) != 0 then
            set dx = GetUnitX(u) - x
            set dy = GetUnitY(u) - y
            if dx * dx + dy * dy < rr then
                set busy = true
            endif
        endif
    endloop
    set i = 0
    loop
        exitwhen i > 63
        if chPeace[i] != null and GetUnitTypeId(chPeace[i]) != 0 then
            set dx = GetUnitX(chPeace[i]) - x
            set dy = GetUnitY(chPeace[i]) - y
            if dx * dx + dy * dy < rr then
                set busy = true
            endif
        endif
        set i = i + 1
    endloop
    call DestroyGroup(g)
    set g = null
    set u = null
    return busy
endfunction

function ChaosNearMine takes real x, real y, real r returns boolean
    local integer i = 0
    local real dx
    local real dy
    local real rr = r * r
    loop
        exitwhen i >= chMineN
        set dx = chMineX[i] - x
        set dy = chMineY[i] - y
        if dx * dx + dy * dy < rr then
            return true
        endif
        set i = i + 1
    endloop
    return false
endfunction

function ChaosNearStart takes real x, real y, real r returns boolean
    local integer i = 0
    local integer sl
    local real dx
    local real dy
    local real rr = r * r
    loop
        exitwhen i > 23
        if ChaosIsPlaying(i) then
            set sl = GetPlayerStartLocation(Player(i))
            if sl >= 0 then
                set dx = GetStartLocationX(sl) - x
                set dy = GetStartLocationY(sl) - y
                if dx * dx + dy * dy < rr then
                    return true
                endif
            endif
        endif
        set i = i + 1
    endloop
    return false
endfunction

// is this one of the event's own camp units? (they are neutral passive too)
function ChaosIsPeace takes unit u returns boolean
    local integer i = 0
    loop
        exitwhen i > 63
        if chPeace[i] == u then
            return true
        endif
        set i = i + 1
    endloop
    return false
endfunction

// true when a neutral BUILDING sits inside r - fountain, marketplace, mercenary
// camp, tavern, shipyard. Creep huts are neutral-aggressive and already caught
// by ChaosCampBusy; gold mines are handled by ChaosNearMine.
function ChaosCampBlocked takes real x, real y, real r returns boolean
    local group g = CreateGroup()
    local unit u
    local integer id
    local boolean blocked = false
    call GroupEnumUnitsInRange(g, x, y, r, null)
    loop
        set u = FirstOfGroup(g)
        exitwhen u == null
        call GroupRemoveUnit(g, u)
        if GetUnitTypeId(u) != 0 then
            if GetOwningPlayer(u) == Player(PLAYER_NEUTRAL_PASSIVE) and IsUnitType(u, UNIT_TYPE_STRUCTURE) then
                set id = GetUnitTypeId(u)
                if id != 'ngol' and id != 'ugol' then
                    if not ChaosIsPeace(u) then
                        set blocked = true
                    endif
                endif
            endif
        endif
    endloop
    call DestroyGroup(g)
    set g = null
    set u = null
    return blocked
endfunction

function ChaosCampOk takes real x, real y returns boolean
    if not ChaosWalkClear(x, y, 200.0) then
        return false
    endif
    if ChaosCampBusy(x, y, 760.0) then
        return false
    endif
    if ChaosCampBlocked(x, y, 750.0) then
        return false
    endif
    if ChaosNearMine(x, y, 1100.0) then
        return false
    endif
    if ChaosNearStart(x, y, 1500.0) then
        return false
    endif
    return true
endfunction

function ChaosCampFar takes real x, real y, real ex, real ey, real mind returns boolean
    local real dx = x - ex
    local real dy = y - ey
    if mind <= 0.0 then
        return true
    endif
    return dx * dx + dy * dy >= mind * mind
endfunction

function ChaosCampSpotEx takes real ex, real ey, real mind returns boolean
    local integer try = 0
    local integer k
    local real x
    local real y
    local real x0
    local real x1
    local real y0
    local real y1
    loop
        exitwhen try >= 90
        if chCampN > 0 then
            set k = GetRandomInt(0, chCampN - 1)
            set x = chCampX[k]
            set y = chCampY[k]
        else
            set x = ChaosCenterX()
            set y = ChaosCenterY()
        endif
        if ChaosCampOk(x, y) then
            if ChaosCampFar(x, y, ex, ey, mind) then
                set chSpotX = x
                set chSpotY = y
                return true
            endif
        endif
        set try = try + 1
    endloop
    set x0 = ChaosMinX() + 900.0
    set x1 = ChaosMaxX() - 900.0
    set y0 = ChaosMinY() + 900.0
    set y1 = ChaosMaxY() - 900.0
    if x1 > x0 and y1 > y0 then
        set try = 0
        loop
            exitwhen try >= 140
            set x = GetRandomReal(x0, x1)
            set y = GetRandomReal(y0, y1)
            if ChaosCampOk(x, y) then
                if ChaosCampFar(x, y, ex, ey, mind) then
                    set chSpotX = x
                    set chSpotY = y
                    return true
                endif
            endif
            set try = try + 1
        endloop
    endif
    return false
endfunction

function ChaosCampSpot takes nothing returns boolean
    return ChaosCampSpotEx(0.0, 0.0, 0.0)
endfunction

function ChaosWildAway takes real dist returns nothing
    local integer try = 0
    loop
        exitwhen try >= 80
        set chSpotX = ChaosWildX()
        set chSpotY = ChaosWildY()
        if not ChaosNearStart(chSpotX, chSpotY, dist) then
            if ChaosWalkable(chSpotX, chSpotY) then
                return
            endif
        endif
        set try = try + 1
    endloop
endfunction

function ChaosCampAcross takes real ex, real ey returns boolean
    local integer try = 0
    local integer k
    local real x
    local real y
    local real dx
    local real dy
    local real vx = ex - ChaosCenterX()
    local real vy = ey - ChaosCenterY()
    loop
        exitwhen try >= 160
        if chCampN > 0 then
            set k = GetRandomInt(0, chCampN - 1)
            set x = chCampX[k]
            set y = chCampY[k]
        else
            set x = ChaosCenterX()
            set y = ChaosCenterY()
        endif
        if ChaosCampOk(x, y) then
            set dx = x - ChaosCenterX()
            set dy = y - ChaosCenterY()
            if dx * vx + dy * vy < 0.0 then
                set chSpotX = x
                set chSpotY = y
                return true
            endif
        endif
        set try = try + 1
    endloop
    return false
endfunction

function ChaosCampCount takes nothing returns integer
    return 4
endfunction

function ChaosCampBuild takes integer t returns integer
    if t == 1 then
        return 'ndh3'
    elseif t == 2 then
        return 'nfr1'
    endif
    return 0
endfunction

function ChaosCampLeader takes integer t returns integer
    if t == 0 then
        return 'Npbm'
    elseif t == 1 then
        return 'Naka'
    elseif t == 2 then
        return 'nfra'
    endif
    return 'ntkc'
endfunction

function ChaosCampFollowers takes integer t returns integer
    if t == 1 then
        return 4
    endif
    return 3
endfunction

function ChaosCampFollower takes integer t, integer i returns integer
    if t == 0 then
        if i == 0 then
            return 'npn1'
        elseif i == 1 then
            return 'npn2'
        endif
        return 'npn3'
    elseif t == 1 then
        if i == 0 then
            return 'ndrn'
        elseif i == 1 then
            return 'ndrp'
        elseif i == 2 then
            return 'ndrs'
        endif
        return 'ndrm'
    elseif t == 2 then
        if i == 0 then
            return 'nfrg'
        elseif i == 1 then
            return 'nfrs'
        endif
        return 'nfrb'
    endif
    if i == 0 then
        return 'ntkw'
    elseif i == 1 then
        return 'ntks'
    endif
    return 'ntkh'
endfunction

// Keg items are the runes' models with the power-up ability stripped, so a
// pickup fires only the camp buff (ChaosKegDrink) and never the rune's own
// mana/shield/dispel/speed effect. Built into the map as war3map.w3t; the
// rawcodes here mirror tools/w3t.py.
function ChaosCampItem takes integer t returns integer
    if t == 1 then
        return 'ckg1'
    elseif t == 2 then
        return 'ckg2'
    elseif t == 3 then
        return 'ckg3'
    endif
    return 'ckg4'
endfunction

function ChaosCampBuff takes integer t returns integer
    if t == 1 then
        return 'Ainf'
    elseif t == 2 then
        return 'Aroa'
    elseif t == 3 then
        return 'AUfa'
    endif
    return 'Ablo'
endfunction

function ChaosCampOrder takes integer t returns string
    if t == 1 then
        return "innerfire"
    elseif t == 2 then
        return "roar"
    elseif t == 3 then
        return "frostarmor"
    endif
    return "bloodlust"
endfunction

function ChaosCampArea takes integer t returns boolean
    if t == 2 then
        return true
    endif
    return false
endfunction

function ChaosCampDummy takes integer t returns integer
    if t == 1 then
        return 'hsor'
    endif
    return 'hmpr'
endfunction

function ChaosCampName takes integer t returns string
    if t == 0 then
        return ChaosT("Pandaren", "Pandaren")
    elseif t == 1 then
        return ChaosT("Draenei", "Draenei")
    elseif t == 2 then
        return ChaosT("Furbolg", "Furbolg")
    endif
    return ChaosT("Tuskarr", "Tuskarr")
endfunction

function ChaosCampFree takes nothing returns integer
    local integer i = 0
    loop
        exitwhen i > 3
        if chCamps[i] == null or GetUnitTypeId(chCamps[i]) == 0 then
            return i
        endif
        set i = i + 1
    endloop
    return -1
endfunction

function ChaosIsCamp takes unit u returns boolean
    local integer i = 0
    loop
        exitwhen i > 3
        if chCamps[i] == u then
            return true
        endif
        set i = i + 1
    endloop
    return false
endfunction

function ChaosKegAdd takes integer id, real x, real y, integer t returns nothing
    local integer i = 0
    loop
        exitwhen i > 31
        if chKeg[i] == null then
            set chKeg[i] = CreateItem(id, x, y)
            set chKegT[i] = t + 1
            return
        endif
        set i = i + 1
    endloop
endfunction

function ChaosKegDrink takes unit t, item it, integer campT returns nothing
    call RemoveItem(it)
    call ChaosBless(t, ChaosCampBuff(campT), ChaosCampOrder(campT), ChaosCampDummy(campT), ChaosCampArea(campT))
endfunction

function ChaosCampReward takes real x, real y returns nothing
    call ChaosDropNamed(x, y, ChaosNamedCount(4))
    call CreateItem('pnvu', x - 90.0, y)
    call ChaosGoldToAll(100)
    call ChaosSay(ChaosT("|cffcc99ffA camp is broken, and its people scatter.|r", "|cffcc99ffTábor je rozbit a jeho lid se rozprchá.|r"))
endfunction

// Spend a pre-levelled hero's skill points so it actually has its spells.
// SetHeroLevel() grants the points but never learns anything.
function ChaosLearnSkills takes unit u returns nothing
    local integer i
    local integer rank = 0
    local ability ab
    if not IsUnitType(u, UNIT_TYPE_HERO) then
        return
    endif
    loop
        exitwhen rank >= 3
        set i = 0
        loop
            exitwhen i > 12
            if GetHeroSkillPoints(u) <= 0 then
                return
            endif
            set ab = BlzGetUnitAbilityByIndex(u, i)
            if ab == null then
                exitwhen true
            endif
            call SelectHeroSkill(u, BlzGetAbilityId(ab))
            set ab = null
            set i = i + 1
        endloop
        set rank = rank + 1
    endloop
endfunction

function ChaosCampPlace takes real x, real y, integer t returns nothing
    local integer st = ChaosStrOf(4)
    local integer slot = ChaosCampFree()
    local integer cid = ChaosNewGroup()
    local integer i = 0
    local integer bid
    local real ang
    local unit u
    if slot < 0 then
        return
    endif
    set chCampK[slot] = t
    set bid = ChaosCampBuild(t)
    if bid != 0 then
        set u = CreateUnit(Player(PLAYER_NEUTRAL_PASSIVE), bid, x, y, 270.0)
        call ChaosPeaceAdd(u, cid)
        call ChaosTint(u, 4)
        set u = null
    endif
    set u = CreateUnit(Player(PLAYER_NEUTRAL_PASSIVE), ChaosCampLeader(t), x + 200.0, y, 270.0)
    if IsUnitType(u, UNIT_TYPE_HERO) then
        call SetHeroLevel(u, 3 + 2 * st, false)
    endif
    call ChaosLearnSkills(u)
    call UnitRemoveAbility(u, 'ANef')
    call BlzSetUnitName(u, ChaosCampName(t) + ChaosT(" warden", " správce"))
    call ChaosPeaceAdd(u, cid)
    call ChaosTint(u, 4)
    call TriggerRegisterUnitEvent(chTrigDeath, u, EVENT_UNIT_DEATH)
    set chCamps[slot] = u
    set u = null
    loop
        exitwhen i >= ChaosCampFollowers(t)
        set ang = GetRandomReal(0.0, 6.283185)
        set u = CreateUnit(Player(PLAYER_NEUTRAL_PASSIVE), ChaosCampFollower(t, i), x + 320.0 * Cos(ang), y + 320.0 * Sin(ang), 270.0)
        call ChaosPeaceAdd(u, cid)
        call ChaosTint(u, 4)
        set u = null
        set i = i + 1
    endloop
    call ChaosKegAdd(ChaosCampItem(t), x + 420.0, y + 420.0, t)
endfunction

function ChaosCampGive takes nothing returns nothing
    local integer i = 0
    local integer k = 0
    local integer n = 0
    local real ang
    loop
        exitwhen i > 3
        if chCamps[i] != null and GetUnitTypeId(chCamps[i]) != 0 then
            if GetOwningPlayer(chCamps[i]) == Player(PLAYER_NEUTRAL_PASSIVE) then
                set n = 0
                set k = 0
                loop
                    exitwhen k > 31
                    if chKeg[k] != null and chKegT[k] == chCampK[i] + 1 then
                        set n = n + 1
                    endif
                    set k = k + 1
                endloop
                if n < 2 then
                    set ang = GetRandomReal(0.0, 6.283185)
                    call ChaosKegAdd(ChaosCampItem(chCampK[i]), GetUnitX(chCamps[i]) + 420.0 * Cos(ang), GetUnitY(chCamps[i]) + 420.0 * Sin(ang), chCampK[i])
                endif
            endif
        endif
        set i = i + 1
    endloop
endfunction

function ChaosPlacedClear takes nothing returns nothing
    set chPlacedN = 0
endfunction

function ChaosPlacedAdd takes real x, real y returns nothing
    if chPlacedN >= 16 then
        return
    endif
    set chPlacedX[chPlacedN] = x
    set chPlacedY[chPlacedN] = y
    set chPlacedN = chPlacedN + 1
endfunction

// true when (x,y) is at least "mind" away from every camp placed so far
function ChaosPlacedFar takes real x, real y, real mind returns boolean
    local integer i = 0
    local real dx
    local real dy
    if mind <= 0.0 then
        return true
    endif
    loop
        exitwhen i >= chPlacedN
        set dx = chPlacedX[i] - x
        set dy = chPlacedY[i] - y
        if dx * dx + dy * dy < mind * mind then
            return false
        endif
        set i = i + 1
    endloop
    return true
endfunction

// roughly opposite (x,y) about the map centre: the exact mirror when it is
// usable, else the nearest usable spot on the far side. Sets chSpotX/Y.
function ChaosCampMirror takes real x, real y, real mind returns boolean
    local real cx = ChaosCenterX()
    local real cy = ChaosCenterY()
    local real dx = x - cx
    local real dy = y - cy
    local real ang = Atan2(dy, dx)
    local real dist = SquareRoot(dx * dx + dy * dy)
    local integer r = 0
    local integer a = 0
    local real d
    local real t
    local real px
    local real py
    loop
        exitwhen r > 4
        if r == 0 then
            set d = dist
        elseif r == 1 then
            set d = dist * 0.85
        elseif r == 2 then
            set d = dist * 0.7
        elseif r == 3 then
            set d = dist * 1.15
        else
            set d = dist * 0.55
        endif
        set a = 0
        loop
            exitwhen a > 4
            set t = ang + 3.14159265 + I2R(a - 2) * 0.22
            set px = cx + d * Cos(t)
            set py = cy + d * Sin(t)
            if ChaosCampOk(px, py) then
                if ChaosPlacedFar(px, py, mind) then
                    set chSpotX = px
                    set chSpotY = py
                    return true
                endif
            endif
            set a = a + 1
        endloop
        set r = r + 1
    endloop
    return false
endfunction

function ChaosStartCamps takes nothing returns nothing
    local integer count = ChaosPlayers()
    local integer placed = 0
    local integer i
    local integer j
    local integer tmp
    local real ax
    local real ay
    local real diag
    local real mind
    local boolean ok
    call ChaosDbg(ChaosT("|cffcc99ff[camps] placing|r", "|cffcc99ff[tábory] rozmisťuji|r"))
    set chCampPool[0] = 0
    set chCampPool[1] = 1
    set chCampPool[2] = 2
    set chCampPool[3] = 3
    set i = 3
    loop
        exitwhen i < 1
        set j = GetRandomInt(0, i)
        set tmp = chCampPool[i]
        set chCampPool[i] = chCampPool[j]
        set chCampPool[j] = tmp
        set i = i - 1
    endloop
    if count > 4 then
        set count = 4
    endif
    set diag = SquareRoot((ChaosMaxX() - ChaosMinX()) * (ChaosMaxX() - ChaosMinX()) + (ChaosMaxY() - ChaosMinY()) * (ChaosMaxY() - ChaosMinY()))
    call ChaosPlacedClear()
    // camps come in MIRRORED PAIRS about the centre, so the pair is equidistant
    // from the middle - as fair as a melee map allows. Roughly mirror where the
    // far side is water, cliff or a base.
    loop
        exitwhen placed >= count
        set mind = 0.22 * diag
        set i = 0
        set ok = false
        loop
            exitwhen i >= 30
            set ok = ChaosCampSpot()
            if ok then
                if ChaosPlacedFar(chSpotX, chSpotY, mind) then
                    set i = 999
                else
                    set ok = false
                    set i = i + 1
                    if i == 15 then
                        set mind = mind * 0.5
                    endif
                    if i == 25 then
                        set mind = 0.0
                    endif
                endif
            else
                set i = i + 1
            endif
        endloop
        if ok then
            set ax = chSpotX
            set ay = chSpotY
            call ChaosCampPlace(ax, ay, chCampPool[placed])
            call ChaosPlacedAdd(ax, ay)
            call ChaosPingAdd(null, ax, ay, 200, 220, 255)
            set placed = placed + 1
            // the second of the pair, opposite the first
            if placed < count then
                if ChaosCampMirror(ax, ay, mind) then
                    call ChaosCampPlace(chSpotX, chSpotY, chCampPool[placed])
                    call ChaosPlacedAdd(chSpotX, chSpotY)
                    call ChaosPingAdd(null, chSpotX, chSpotY, 200, 220, 255)
                    set placed = placed + 1
                endif
            endif
        else
            set placed = placed + 1
        endif
    endloop
    call ChaosDbg(ChaosT("|cffcc99ff[camps] placed|r", "|cffcc99ff[tábory] rozmístěny|r"))
    call ChaosSay(ChaosT("|cffffcc00EVENT: Camps of wanderers have settled across the land - each keeps its own gift.|r", "|cffffcc00UDÁLOST: Po zemi se rozložily tábory pocestných - každý střeží svůj dar.|r"))
endfunction

//---------------------------------------------------------------------------
//  Event 5: Demon Awakening (dormant sealed shrine; wakes when attacked)
//---------------------------------------------------------------------------
function ChaosAwakenNow takes nothing returns nothing
    local integer i = 0
    local real x
    local real y
    local unit u
    if chSeal == null or GetUnitTypeId(chSeal) == 0 then
        return
    endif
    set x = GetUnitX(chSeal)
    set y = GetUnitY(chSeal)
    loop
        exitwhen i >= ChaosScale(4, ChaosStrOf(5))
        set u = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), 'nfel', x + GetRandomReal(-260.0, 260.0), y + GetRandomReal(-260.0, 260.0), 0.0)
        call ChaosNosleep(u)
        call ChaosApplyPower(u, 5)
        call IssuePointOrder(u, "attack", ChaosRandX(), ChaosRandY())
        set u = null
        set i = i + 1
    endloop
    set u = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), 'nbal', x, y + 160.0, 0.0)
    call ChaosNosleep(u)
    call ChaosApplyPower(u, 5)
    call IssuePointOrder(u, "attack", ChaosRandX(), ChaosRandY())
    set u = null
    set u = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), 'nerd', x, y - 160.0, 0.0)
    call ChaosNosleep(u)
    call ChaosApplyPower(u, 5)
    call IssuePointOrder(u, "attack", ChaosRandX(), ChaosRandY())
    set u = null
    call ChaosSay(ChaosT("|cffff0000The shrine splits, and what slept beneath it wakes hungry.|r", "|cffff0000Svatyně puká a to, co pod ní spalo, se budí hladové.|r"))
endfunction

function ChaosStartAwaken takes nothing returns nothing
    local real cx = ChaosCenterX() + GetRandomReal(-1500.0, 1500.0)
    local real cy = ChaosCenterY() + GetRandomReal(-1500.0, 1500.0)
    local integer i = 0
    local unit u
    set chAwake = false
    set chSeal = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), 'nshr', cx, cy, 270.0)
    call ChaosNosleep(chSeal)
    call ChaosApplyPower(chSeal, 5)
    loop
        exitwhen i > 2
        set u = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), 'nfgb', cx + GetRandomReal(-220.0, 220.0), cy + GetRandomReal(-220.0, 220.0), 0.0)
        call ChaosNosleep(u)
        call ChaosApplyPower(u, 5)
        set u = null
        set i = i + 1
    endloop
    call TriggerRegisterUnitEvent(chTrigDmg, chSeal, EVENT_UNIT_DAMAGED)
    call TriggerRegisterUnitEvent(chTrigDeath, chSeal, EVENT_UNIT_DEATH)
    call ChaosPingAdd(chSeal, 0.0, 0.0, 255, 102, 0)
    call ChaosSay(ChaosT("|cffff6600EVENT: A sealed shrine stands alone in the wilds, and something sleeps beneath it.|r", "|cffff6600UDÁLOST: V divočině stojí sama uzavřená svatyně a pod ní něco spí.|r"))
endfunction

//---------------------------------------------------------------------------
//  Event 6: Dragon roost (a dragon egg lies unclaimed; whoever takes it wakes the mother)
//---------------------------------------------------------------------------
function ChaosEggHatch takes integer st, real x, real y, real tx, real ty, player thief returns nothing
    // No alliance editing at all: Player(12) is Neutral Hostile, i.e. every
    // creep on the map. Touching it turned the whole world passive. The dragon
    // is simply spawned on the thief and left plain hostile to everyone.
    call ChaosOffscreen(x, y, 450.0)
    set chDragon = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), 'nrdr', chOffX, chOffY, 270.0)
    call ChaosNosleep(chDragon)
    call BlzSetUnitName(chDragon, ChaosT("the Mother of Broods", "Matka plodů"))
    call BlzSetUnitMaxHP(chDragon, 1600 + 1200 * st)
    call SetUnitLifeBJ(chDragon, GetUnitState(chDragon, UNIT_STATE_MAX_LIFE))
    call SetUnitScale(chDragon, 1.6, 1.6, 1.6)
    call SetUnitMoveSpeed(chDragon, 300.0)
    call IssuePointOrder(chDragon, "attack", tx, ty)
    call TriggerRegisterUnitEvent(chTrigDeath, chDragon, EVENT_UNIT_DEATH)
    call ChaosPingAdd(chDragon, 0.0, 0.0, 0, 255, 255)
    call ChaosSay(ChaosT("|cff00ffffThe egg is claimed - and its mother wakes, raging at anything that moves.|r", "|cff00ffffVejce je odcizeno - a jeho matka se probouzí a útočí na všechno, co se hne.|r"))
endfunction

function ChaosItemPicked takes nothing returns nothing
    local unit t = GetTriggerUnit()
    local item it = GetManipulatedItem()
    local integer k = 0
    local integer ct = 0
    local real x
    local real y
    local real tx
    local real ty
    local real ang
    local real mx
    local real my
    local integer i = 0
    local unit u
    loop
        exitwhen k > 31
        if chKeg[k] != null and chKeg[k] == it then
            set ct = chKegT[k]
            set chKeg[k] = null
            set chKegT[k] = 0
            call ChaosKegDrink(t, it, ct - 1)
            set t = null
            set it = null
            return
        endif
        set k = k + 1
    endloop
    if chEgg == null or it != chEgg then
        set t = null
        set it = null
        return
    endif
    set chEgg = null
    set chDragonOut = true
    set x = GetUnitX(t)
    set y = GetUnitY(t)
    set tx = GetStartLocationX(GetPlayerStartLocation(GetOwningPlayer(t)))
    set ty = GetStartLocationY(GetPlayerStartLocation(GetOwningPlayer(t)))
    call ChaosEggHatch(ChaosStrOf(6), x, y, tx, ty, GetOwningPlayer(t))
    set t = null
    set it = null
endfunction

function ChaosStartDragon takes nothing returns nothing
    local real cx = ChaosCenterX() + GetRandomReal(-3000.0, 3000.0)
    local real cy = ChaosCenterY() + GetRandomReal(-3000.0, 3000.0)
    set chDragonOut = false
    set chEgg = CreateItem('fgrd', cx, cy)
    call ChaosPingAdd(null, cx, cy, 0, 255, 255)
    call ChaosSay(ChaosT("|cff00ffffEVENT: A dragon roost lies unguarded, and an egg rests unclaimed.|r", "|cff00ffffUDÁLOST: Dračí hnízdo leží nehlídané a vejce odpočívá nevyzvednuté.|r"))
endfunction

//---------------------------------------------------------------------------
//  Event 7: Lord of Terror (old-school Diablo style boss)
//---------------------------------------------------------------------------
function ChaosBossReward takes nothing returns nothing
    local real x = GetUnitX(chBoss)
    local real y = GetUnitY(chBoss)
    local unit k = GetKillingUnitBJ()
    call ChaosDropNamed(x, y, 2)
    call CreateItem('tpow', x + 110.0, y)
    call CreateItem('tkno', x - 110.0, y)
    call CreateItem('manh', x, y + 110.0)
    if k != null then
        call SetPlayerState(GetOwningPlayer(k), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(GetOwningPlayer(k), PLAYER_STATE_RESOURCE_GOLD) + 500)
        call ChaosSay(ChaosT("|cffff8000The Lord of Terror is slain - two treasures and a satchel of tomes go to ", "|cffff8000Pán hrůzy je zabit - dva poklady a váček svitků dostává ") + GetPlayerName(GetOwningPlayer(k)) + ".|r")
    else
        call ChaosSay(ChaosT("|cffff8000The Lord of Terror is slain, and two treasures and some tomes spill out.|r", "|cffff8000Pán hrůzy je zabit a vysypou se dva poklady a několik svitků.|r"))
    endif
    set k = null
endfunction

function ChaosBossKind takes integer k returns integer
    if k == 0 then
        return 'Nplh'
    elseif k == 1 then
        return 'Nman'
    elseif k == 2 then
        return 'ndqs'
    elseif k == 3 then
        return 'nfgo'
    elseif k == 4 then
        return 'uabo'
    endif
    return 'nskg'
endfunction

// The Diablo bosses keep their English names: translating them reads wrong
// ("Andariel, Dívka úzkosti"), so they are deliberately not run through ChaosT.
function ChaosBossName takes integer k returns string
    if k == 0 then
        return "Diablo, Lord of Terror"
    elseif k == 1 then
        return "Baal, Lord of Destruction"
    elseif k == 2 then
        return "Andariel, Maiden of Anguish"
    elseif k == 3 then
        return "Duriel, Lord of Pain"
    elseif k == 4 then
        return "the Butcher"
    endif
    return "Leoric, the Skeleton King"
endfunction

function ChaosStartDiablo takes nothing returns nothing
    local real cx = ChaosCenterX() + GetRandomReal(-2200.0, 2200.0)
    local real cy = ChaosCenterY() + GetRandomReal(-2200.0, 2200.0)
    local real tx = ChaosRandX()
    local real ty = ChaosRandY()
    local integer st = ChaosStrOf(7)
    local integer k = GetRandomInt(0, 5)
    local integer dmg = 150 + 25 * (st - 1)
    local real sc = 2.0 + 0.2 * I2R(st)
    local string nm = ChaosBossName(k)
    set chBoss = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), ChaosBossKind(k), cx, cy, 270.0)
    call ChaosNosleep(chBoss)
    if IsUnitType(chBoss, UNIT_TYPE_HERO) then
        call SetHeroLevel(chBoss, 5 + 2 * st, false)
    endif
    call ChaosLearnSkills(chBoss)
    call BlzSetUnitName(chBoss, nm)
    call BlzSetUnitMaxHP(chBoss, 3000 + 2000 * st)
    call SetUnitLifeBJ(chBoss, GetUnitState(chBoss, UNIT_STATE_MAX_LIFE))
    call SetUnitScale(chBoss, sc, sc, sc)
    call ChaosApplyPower(chBoss, 7)
    // Leoric, the Skeleton King: two of his DotA kit - Wraithfire Blast (a
    // stunning fire bolt) and Mortal Strike (critical strike). No Reincarnation.
    if GetUnitTypeId(chBoss) == 'nskg' then
        call UnitAddAbility(chBoss, 'ACfb')
        call BlzSetUnitMaxMana(chBoss, 1200)
        call SetUnitManaBJ(chBoss, 1200.0)
        call UnitAddAbility(chBoss, 'ACct')
    endif
    call BlzSetUnitBaseDamage(chBoss, (BlzGetUnitBaseDamage(chBoss, 0) * dmg) / 100, 0)
    if BlzGetUnitDiceSides(chBoss, 0) > 0 then
        call BlzSetUnitDiceSides(chBoss, (BlzGetUnitDiceSides(chBoss, 0) * dmg) / 100 + 1, 0)
    endif
    call IssuePointOrder(chBoss, "attack", tx, ty)
    call TriggerRegisterUnitEvent(chTrigDeath, chBoss, EVENT_UNIT_DEATH)
    call ChaosPingAdd(chBoss, 0.0, 0.0, 255, 128, 0)
    call ChaosSay(ChaosT("|cffff8000EVENT: Something ancient stalks the wilds alone - " + nm + ".|r", "|cffff8000UDÁLOST: Divočinou se samotářsky plíží cosi prastarého - " + nm + ".|r"))
endfunction

//---------------------------------------------------------------------------
//  Event 8: Warband Skirmish (two subfactions fight; you pick a side)
//---------------------------------------------------------------------------
function ChaosFacCount takes nothing returns integer
    return 6
endfunction

function ChaosFacHeroName takes integer f returns string
    if f == 0 then
        return "Durrik Ironbeard"
    elseif f == 1 then
        return "Aelith Sunveil"
    elseif f == 2 then
        return "Zul'karr"
    elseif f == 3 then
        return "Tahu Stormhoof"
    elseif f == 4 then
        return "Var'thok"
    endif
    return "Naethara Moonwing"
endfunction

function ChaosFacHero takes integer f returns integer
    if f == 0 then
        return 'Hmkg'
    elseif f == 1 then
        return 'Hblm'
    elseif f == 2 then
        return 'Oshd'
    elseif f == 3 then
        return 'Otch'
    elseif f == 4 then
        return 'Ucrl'
    endif
    return 'Ekee'
endfunction

function ChaosFacUnit takes integer f, integer i returns integer
    if f == 0 then
        if i == 0 then
            return 'hfoo'
        elseif i == 1 then
            return 'hrif'
        endif
        return 'hmtm'
    elseif f == 1 then
        if i == 0 then
            return 'hspt'
        elseif i == 1 then
            return 'hdhw'
        endif
        return 'hmpr'
    elseif f == 2 then
        if i == 0 then
            return 'otbk'
        elseif i == 1 then
            return 'odoc'
        endif
        return 'ogru'
    elseif f == 3 then
        if i == 0 then
            return 'ospw'
        elseif i == 1 then
            return 'otau'
        endif
        return 'okod'
    elseif f == 4 then
        if i == 0 then
            return 'ucry'
        elseif i == 1 then
            return 'unec'
        endif
        return 'ugho'
    endif
    if i == 0 then
        return 'edoc'
    elseif i == 1 then
        return 'edry'
    endif
    return 'efdr'
endfunction

function ChaosFacName takes integer f returns string
    if f == 0 then
        return ChaosT("Dwarven warband", "Trpasličí družina")
    elseif f == 1 then
        return ChaosT("Blood Elf warband", "Družina krvavých elfů")
    elseif f == 2 then
        return ChaosT("Troll warband", "Trollí družina")
    elseif f == 3 then
        return ChaosT("Tauren warband", "Taurení družina")
    elseif f == 4 then
        return ChaosT("Undead warband", "Družina nemrtvých")
    endif
    return ChaosT("Night Elf warband", "Družina nočních elfů")
endfunction

function ChaosSetupSkirmish takes nothing returns nothing
    local integer i = 0
    loop
        exitwhen i > 23
        call SetPlayerAlliance(Player(13), Player(i), ALLIANCE_PASSIVE, true)
        call SetPlayerAlliance(Player(i), Player(13), ALLIANCE_PASSIVE, true)
        call SetPlayerAlliance(Player(13), Player(i), ALLIANCE_SHARED_VISION, true)
        call SetPlayerAlliance(Player(14), Player(i), ALLIANCE_PASSIVE, true)
        call SetPlayerAlliance(Player(i), Player(14), ALLIANCE_PASSIVE, true)
        call SetPlayerAlliance(Player(14), Player(i), ALLIANCE_SHARED_VISION, true)
        set i = i + 1
    endloop
    // event-owned neutrals must not fight each other: dragon (12) vs warbands (13/14)
    call SetPlayerAlliance(Player(12), Player(13), ALLIANCE_PASSIVE, true)
    call SetPlayerAlliance(Player(13), Player(12), ALLIANCE_PASSIVE, true)
    call SetPlayerAlliance(Player(12), Player(14), ALLIANCE_PASSIVE, true)
    call SetPlayerAlliance(Player(14), Player(12), ALLIANCE_PASSIVE, true)
    call SetPlayerAlliance(Player(13), Player(14), ALLIANCE_PASSIVE, false)
    call SetPlayerAlliance(Player(14), Player(13), ALLIANCE_PASSIVE, false)
endfunction

// a cleared patch for a fight: prefer one well away from the bases, settle for
// anywhere walkable, and give up cheaply. The old search (ChaosCampSpot x150,
// itself up to 230 unit enumerations) could run to tens of thousands of
// enumerations and kill the thread on the op limit on a small map - which left
// the director "busy" for the whole event window. The clear radius only has to
// cover the spawn formation (~160), not a whole camp footprint.
function ChaosWarSpotRange takes real mind returns boolean
    local integer try = 0
    local real x
    local real y
    loop
        exitwhen try >= 40
        set x = ChaosWildX()
        set y = ChaosWildY()
        if ChaosWalkClear(x, y, 160.0) then
            if mind <= 0.0 or not ChaosNearStart(x, y, mind) then
                set chSpotX = x
                set chSpotY = y
                return true
            endif
        endif
        set try = try + 1
    endloop
    return false
endfunction

function ChaosWarSpot takes nothing returns boolean
    if ChaosWarSpotRange(1200.0) then
        return true
    endif
    return ChaosWarSpotRange(0.0)
endfunction

// the other warband's patch: close enough to fight almost at once, so a tight
// map still gets its brawl rather than no event at all
function ChaosWarFoe takes real fx, real fy returns boolean
    local integer try = 0
    local real ang = GetRandomReal(0.0, 6.283185)
    local real x
    local real y
    loop
        exitwhen try >= 24
        set x = fx + 800.0 * Cos(ang)
        set y = fy + 800.0 * Sin(ang)
        if x < ChaosMinX() + 500.0 then
            set x = ChaosMinX() + 500.0
        endif
        if x > ChaosMaxX() - 500.0 then
            set x = ChaosMaxX() - 500.0
        endif
        if y < ChaosMinY() + 500.0 then
            set y = ChaosMinY() + 500.0
        endif
        if y > ChaosMaxY() - 500.0 then
            set y = ChaosMaxY() - 500.0
        endif
        if ChaosWalkClear(x, y, 160.0) then
            set chSpotX = x
            set chSpotY = y
            return true
        endif
        set ang = ang + 0.618
        set try = try + 1
    endloop
    return false
endfunction

function ChaosSkirmishUnit takes integer side, integer cid, player pl, integer id, real x, real y, real fx, real fy returns nothing
    local unit u = CreateUnit(pl, id, x, y, 270.0)
    if u == null then
        return
    endif
    call ChaosNosleep(u)
    call ChaosApplyPower(u, 8)
    if IsUnitType(u, UNIT_TYPE_HERO) then
        call SetHeroLevel(u, 5 + chFired / 3, false)
    endif
    call ChaosLearnSkills(u)
    call BlzSetUnitMaxHP(u, (BlzGetUnitMaxHP(u) * 3) / 2)
    call SetUnitLifeBJ(u, GetUnitState(u, UNIT_STATE_MAX_LIFE))
    call BlzSetUnitBaseDamage(u, (BlzGetUnitBaseDamage(u, 0) * 5) / 4, 0)
    call ChaosPeaceAdd(u, cid)
    call IssuePointOrder(u, "attack", fx, fy)
    if side == 0 then
        set chAngels[chAngelsN] = u
        set chAngelsN = chAngelsN + 1
    else
        set chDevils[chDevilsN] = u
        set chDevilsN = chDevilsN + 1
    endif
    set u = null
endfunction

function ChaosSkirmishReward takes real x, real y returns nothing
    call ChaosDropNamed(x, y, ChaosNamedCount(8))
    call ChaosGoldToAll(100)
    call ChaosSay(ChaosT("|cffffff80The field is strewn with the warband's gear.|r", "|cffffff80Bojiště je poseto výstrojí družiny.|r"))
endfunction

function ChaosSkirmishClear takes nothing returns nothing
    local integer i = 0
    loop
        exitwhen i >= chAngelsN
        if chAngels[i] != null then
            if GetUnitTypeId(chAngels[i]) != 0 then
                call RemoveUnit(chAngels[i])
            endif
        endif
        set chAngels[i] = null
        set i = i + 1
    endloop
    set i = 0
    loop
        exitwhen i >= chDevilsN
        if chDevils[i] != null then
            if GetUnitTypeId(chDevils[i]) != 0 then
                call RemoveUnit(chDevils[i])
            endif
        endif
        set chDevils[i] = null
        set i = i + 1
    endloop
    set chAngelsN = 0
    set chDevilsN = 0
endfunction

// nearest living fighter on the other side (side 0 = angels, 1 = devils)
function ChaosNearestFoe takes unit u, integer side returns unit
    local integer i = 0
    local real ux = GetUnitX(u)
    local real uy = GetUnitY(u)
    local real dx
    local real dy
    local real d
    local real bd = 9999999.0
    local unit e
    local unit best = null
    loop
        if side == 0 then
            exitwhen i >= chDevilsN
            set e = chDevils[i]
        else
            exitwhen i >= chAngelsN
            set e = chAngels[i]
        endif
        if ChaosAlive(e) then
            set dx = GetUnitX(e) - ux
            set dy = GetUnitY(e) - uy
            set d = dx * dx + dy * dy
            if d < bd then
                set bd = d
                set best = e
            endif
        endif
        set i = i + 1
    endloop
    set e = null
    return best
endfunction

// the winner holds the field for a beat, then the field is cleared
function ChaosSkirmishWin takes integer fac, string hn, unit hero, real x, real y returns nothing
    if ChaosAlive(hero) then
        call ChaosSay(ChaosT("|cffffff80", "|cffffff80") + hn + ChaosT("'s warband holds the field.", " vítězí - jeho družina drží pole."))
    else
        call ChaosSay(ChaosT("|cffffff80", "|cffffff80") + hn + ChaosT("'s warband holds the field, but ", " vítězí - jeho družina drží pole, ale ") + hn + ChaosT(" fell in battle.", " padl v bitvě."))
        call ChaosSay(ChaosT("|cffffff80The ", "|cffffff80") + ChaosFacName(fac) + ChaosT(" will drink to ", " bude dnes pít na počest ") + hn + ChaosT("'s name tonight!", "!"))
    endif
    call ChaosSkirmishReward(x, y)
    call TimerStart(chT15, 10.0, false, function ChaosSkirmishClear)
endfunction

function ChaosSkirmishTick takes nothing returns nothing
    local integer i = 0
    local integer aalive = 0
    local integer balive = 0
    local unit foe
    if chAngelP == null then
        call PauseTimer(chT4)
        return
    endif
    set chPhase = chPhase + 1
    loop
        exitwhen i >= chAngelsN
        if ChaosAlive(chAngels[i]) then
            set aalive = aalive + 1
        endif
        set i = i + 1
    endloop
    set i = 0
    loop
        exitwhen i >= chDevilsN
        if ChaosAlive(chDevils[i]) then
            set balive = balive + 1
        endif
        set i = i + 1
    endloop
    if chBattleOver then
        return
    endif
    if chPhase >= 40 then
        set chBattleOver = true
        call PauseTimer(chT4)
        call ChaosBusyEnd()
        call ChaosSkirmishClear()
        call ChaosSay(ChaosT("|cffffff80The warbands lose their nerve and scatter into the wilds.|r", "|cffffff80Družinám dojde odvaha a rozprchnou se do divočiny.|r"))
        return
    endif
    if ModuloInteger(chPhase, 2) == 0 then
        set i = 0
        loop
            exitwhen i >= chAngelsN
            if ChaosAlive(chAngels[i]) then
                set foe = ChaosNearestFoe(chAngels[i], 0)
                if foe != null then
                    call IssueTargetOrder(chAngels[i], "attack", foe)
                else
                    call IssuePointOrder(chAngels[i], "attack", chDevilX, chDevilY)
                endif
            endif
            set i = i + 1
        endloop
        set i = 0
        loop
            exitwhen i >= chDevilsN
            if ChaosAlive(chDevils[i]) then
                set foe = ChaosNearestFoe(chDevils[i], 1)
                if foe != null then
                    call IssueTargetOrder(chDevils[i], "attack", foe)
                else
                    call IssuePointOrder(chDevils[i], "attack", chAngelX, chAngelY)
                endif
            endif
            set i = i + 1
        endloop
        set foe = null
    endif
    if aalive == 0 and balive == 0 then
        set chBattleOver = true
        call PauseTimer(chT4)
        call ChaosBusyEnd()
        call ChaosSay(ChaosT("|cffaaaaaaBoth warbands are spent, and the field is left to the crows.|r", "|cffaaaaaaObě družiny jsou zničeny a bojiště zůstalo havranům.|r"))
        call TimerStart(chT15, 10.0, false, function ChaosSkirmishClear)
    elseif balive == 0 then
        set chBattleOver = true
        call PauseTimer(chT4)
        call ChaosBusyEnd()
        call ChaosSkirmishWin(chFacA, chHeroNameA, chHeroA, chAngelX, chAngelY)
    elseif aalive == 0 then
        set chBattleOver = true
        call PauseTimer(chT4)
        call ChaosBusyEnd()
        call ChaosSkirmishWin(chFacB, chHeroNameB, chHeroB, chDevilX, chDevilY)
    endif
endfunction

// nothing to place: drop the event and release the window at once, rather than
// holding the schedule for the full skirmish timeout
function ChaosSkirmishFizzle takes nothing returns nothing
    call ChaosBusyEnd()
    call ChaosSay(ChaosT("|cffcc99ff[events] the warbands find no ground to meet on - skipping.|r", "|cffcc99ff[events] družiny nenajdou místo pro střet - přeskakuji.|r"))
endfunction

function ChaosStartSkirmish takes nothing returns nothing
    // ONE clash: chFacA/B, chAngelX/Y, chDevilX/Y are single globals, so a
    // second simultaneous fight overwrote the first and the survivors merged.
    local integer fights = 1
    local integer g = 0
    local integer fa
    local integer fb
    local integer i
    local integer k
    local integer j
    local real ax
    local real ay
    local real bx
    local real by
    local real ang
    local real px
    local real py
    local integer cidA
    local integer cidB
    call ChaosDbg(ChaosT("|cffcc99ff[skirmish] raising|r", "|cffcc99ff[potyčka] svolávám|r"))
    if fights > 3 then
        set fights = 3
    endif
    call ChaosSetupSkirmish()
    set chAngelP = Player(13)
    set chAngelsN = 0
    set chDevilsN = 0
    set chPhase = 0
    set chBattleOver = false
    loop
        exitwhen g >= fights
        set fa = GetRandomInt(0, ChaosFacCount() - 1)
        set fb = GetRandomInt(0, ChaosFacCount() - 2)
        if fb >= fa then
            set fb = fb + 1
        endif
        if not ChaosWarSpot() then
            call ChaosSkirmishFizzle()
            return
        endif
        set ax = chSpotX
        set ay = chSpotY
        if not ChaosWarFoe(ax, ay) then
            call ChaosSkirmishFizzle()
            return
        endif
        set bx = chSpotX
        set by = chSpotY
        set chAngelX = ax
        set chAngelY = ay
        set chDevilX = bx
        set chDevilY = by
        set chFacA = fa
        set chFacB = fb
        set cidA = ChaosNewGroup()
        set cidB = ChaosNewGroup()
        set i = 0
        set k = 0
        loop
            exitwhen k >= ChaosScale(4, ChaosStrOf(8))
            set ang = GetRandomReal(0.0, 6.283185)
            call ChaosSkirmishUnit(0, cidA, Player(13), ChaosFacUnit(fa, 0), ax + 120.0 * Cos(ang), ay + 120.0 * Sin(ang), bx, by)
            call ChaosSkirmishUnit(1, cidB, Player(14), ChaosFacUnit(fb, 0), bx + 120.0 * Cos(ang), by + 120.0 * Sin(ang), ax, ay)
            set k = k + 1
        endloop
        set k = 0
        loop
            exitwhen k >= ChaosScale(3, ChaosStrOf(8))
            set ang = GetRandomReal(0.0, 6.283185)
            call ChaosSkirmishUnit(0, cidA, Player(13), ChaosFacUnit(fa, 1), ax + 140.0 * Cos(ang), ay + 140.0 * Sin(ang), bx, by)
            call ChaosSkirmishUnit(1, cidB, Player(14), ChaosFacUnit(fb, 1), bx + 140.0 * Cos(ang), by + 140.0 * Sin(ang), ax, ay)
            set k = k + 1
        endloop
        set k = 0
        loop
            exitwhen k >= ChaosScale(2, ChaosStrOf(8))
            set ang = GetRandomReal(0.0, 6.283185)
            call ChaosSkirmishUnit(0, cidA, Player(13), ChaosFacUnit(fa, 2), ax + 160.0 * Cos(ang), ay + 160.0 * Sin(ang), bx, by)
            call ChaosSkirmishUnit(1, cidB, Player(14), ChaosFacUnit(fb, 2), bx + 160.0 * Cos(ang), by + 160.0 * Sin(ang), ax, ay)
            set k = k + 1
        endloop
        call ChaosSkirmishUnit(0, cidA, Player(13), ChaosFacHero(fa), ax, ay, bx, by)
        call ChaosSkirmishUnit(1, cidB, Player(14), ChaosFacHero(fb), bx, by, ax, ay)
        if chAngelsN == 0 or chDevilsN == 0 then
            call ChaosSkirmishClear()
            call ChaosSkirmishFizzle()
            return
        endif
        set chHeroA = chAngels[chAngelsN - 1]
        set chHeroB = chDevils[chDevilsN - 1]
        set chHeroNameA = ChaosFacHeroName(fa)
        set chHeroNameB = ChaosFacHeroName(fb)
        call BlzSetUnitName(chHeroA, chHeroNameA + ChaosT(", warband captain", ", kapitán družiny"))
        call BlzSetUnitName(chHeroB, chHeroNameB + ChaosT(", warband captain", ", kapitán družiny"))
        call ChaosPingAdd(chHeroA, ax, ay, 255, 200, 200)
        call ChaosPingAdd(chHeroB, bx, by, 200, 200, 255)
        set g = g + 1
    endloop
    call ChaosDbg(ChaosT("|cffcc99ff[skirmish] raised|r", "|cffcc99ff[potyčka] svolána|r"))
    call ChaosSay(ChaosT("|cffffff80EVENT: Warbands clash in the wilds.|r", "|cffffff80UDÁLOST: V divočině se střetávají družiny.|r"))
    call TimerStart(chT4, 5.0, true, function ChaosSkirmishTick)
endfunction

//---------------------------------------------------------------------------
//  Event 9: Haunted crypt (invisible ghosts that hunt workers)
//---------------------------------------------------------------------------
// One bigger, meaner ghost instead of a swarm of small ones. Acquisition is
// switched off, so it only ever attacks what the harass tick hands it - a
// worker - and never wanders off to chew on buildings.
// the haunted-souls unit. Every ghost helper reads this - the spawn, the
// visibility toggle, the harass and the fade - so the id lives in one place.
function ChaosGhostKind takes nothing returns integer
    return 'ngh2'
endfunction

function ChaosGhostSpawnWave takes nothing returns nothing
    local group pool = CreateGroup()
    local integer p = 0
    local integer pick
    local unit c
    local unit u
    local real cx
    local real cy
    local real ang
    // every worker on the map, so the ghost can arrive at one
    set chWkN = 0
    loop
        exitwhen p > 23
        if ChaosIsPlaying(p) then
            call GroupEnumUnitsOfPlayer(pool, Player(p), null)
            loop
                set c = FirstOfGroup(pool)
                exitwhen c == null
                call GroupRemoveUnit(pool, c)
                if GetUnitTypeId(c) != 0 and IsUnitType(c, UNIT_TYPE_PEON) then
                    if chWkN < 64 then
                        set chWkX[chWkN] = GetUnitX(c)
                        set chWkY[chWkN] = GetUnitY(c)
                        set chWkN = chWkN + 1
                    endif
                endif
            endloop
        endif
        set p = p + 1
    endloop
    call DestroyGroup(pool)
    set pool = null
    // arrive right beside a worker (not out in the middle of nowhere), so it
    // actually finds the hands that labour
    if chWkN > 0 then
        set pick = GetRandomInt(0, chWkN - 1)
        set ang = GetRandomReal(0.0, 6.283185)
        set cx = chWkX[pick] + GetRandomReal(420.0, 680.0) * Cos(ang)
        set cy = chWkY[pick] + GetRandomReal(420.0, 680.0) * Sin(ang)
    else
        call ChaosWildAway(2400.0)
        set cx = chSpotX
        set cy = chSpotY
    endif
    set u = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), ChaosGhostKind(), cx, cy, GetRandomReal(0.0, 360.0))
    if u != null then
        call ChaosNosleep(u)
        call ChaosApplyPower(u, 9)
        call UnitRemoveAbility(u, 'ACps')
        call UnitRemoveAbility(u, 'Apos')
        call SetUnitAcquireRange(u, 0.0)
        call BlzSetUnitMaxHP(u, 1000)
        call SetUnitLifeBJ(u, GetUnitState(u, UNIT_STATE_MAX_LIFE))
        call SetUnitMoveSpeed(u, 320.0)
        // a flat, heavy blow: workers run 220-330 HP, so 110-140 a swing is
        // two or three hits - the point of the event is the worker harass
        call BlzSetUnitDiceNumber(u, 0, 0)
        call BlzSetUnitDiceSides(u, 0, 0)
        call BlzSetUnitBaseDamage(u, 95 + 15 * ChaosStrOf(9), 0)
        if not chGhostVis then
            call UnitAddAbility(u, 'Agho')
        endif
        call SetUnitUserData(u, chGhostN)
    endif
    set u = null
endfunction

function ChaosGhostSetVisible takes boolean v returns nothing
    local group ghosts = GetUnitsOfTypeIdAll(ChaosGhostKind())
    local unit g
    loop
        set g = FirstOfGroup(ghosts)
        exitwhen g == null
        call GroupRemoveUnit(ghosts, g)
        if GetUnitTypeId(g) != 0 then
            if v then
                call UnitRemoveAbility(g, 'Agho')
            else
                call UnitAddAbility(g, 'Agho')
            endif
        endif
    endloop
    call DestroyGroup(ghosts)
    set ghosts = null
endfunction

function ChaosGhostHarass takes nothing returns nothing
    local group ghosts = GetUnitsOfTypeIdAll(ChaosGhostKind())
    local group workers = CreateGroup()
    local group pool = CreateGroup()
    local group pick = CreateGroup()
    local integer p = 0
    local unit g
    local unit c
    local unit best
    local real gx
    local real gy
    local real dx
    local real dy
    local real d
    local real bestD
    // gather every worker on the map once per tick (the old 2800-radius,
    // bestD=999999 search only ever found one within ~1000 units)
    loop
        exitwhen p > 23
        if ChaosIsPlaying(p) then
            call GroupEnumUnitsOfPlayer(pool, Player(p), null)
            loop
                set c = FirstOfGroup(pool)
                exitwhen c == null
                call GroupRemoveUnit(pool, c)
                if GetUnitTypeId(c) != 0 and IsUnitType(c, UNIT_TYPE_PEON) then
                    call GroupAddUnit(workers, c)
                endif
            endloop
        endif
        set p = p + 1
    endloop
    loop
        set g = FirstOfGroup(ghosts)
        exitwhen g == null
        call GroupRemoveUnit(ghosts, g)
        if GetUnitTypeId(g) != 0 then
            set gx = GetUnitX(g)
            set gy = GetUnitY(g)
            call GroupClear(pick)
            call GroupAddGroup(workers, pick)
            set best = null
            set bestD = 999999999999999.0
            loop
                set c = FirstOfGroup(pick)
                exitwhen c == null
                call GroupRemoveUnit(pick, c)
                if GetUnitTypeId(c) != 0 then
                    set dx = GetUnitX(c) - gx
                    set dy = GetUnitY(c) - gy
                    set d = dx * dx + dy * dy
                    if d < bestD then
                        set bestD = d
                        set best = c
                    endif
                endif
            endloop
            if best != null then
                // trail the worker for a beat, then strike
                if chGhostN - GetUnitUserData(g) >= 2 then
                    call IssueTargetOrder(g, "attack", best)
                else
                    call IssuePointOrder(g, "move", GetUnitX(best) + GetRandomReal(-160.0, 160.0), GetUnitY(best) + GetRandomReal(-160.0, 160.0))
                endif
            else
                call IssuePointOrder(g, "move", ChaosRandX(), ChaosRandY())
            endif
            set best = null
        endif
    endloop
    call DestroyGroup(ghosts)
    call DestroyGroup(workers)
    call DestroyGroup(pool)
    call DestroyGroup(pick)
    set ghosts = null
    set workers = null
    set pool = null
    set pick = null
endfunction

function ChaosGhostFade takes nothing returns nothing
    local group ghosts = GetUnitsOfTypeIdAll(ChaosGhostKind())
    local unit g
    loop
        set g = FirstOfGroup(ghosts)
        exitwhen g == null
        call GroupRemoveUnit(ghosts, g)
        if GetUnitTypeId(g) != 0 then
            call KillUnit(g)
        endif
    endloop
    call DestroyGroup(ghosts)
    set ghosts = null
    call ChaosSay(ChaosT("|cffbbbbffThe haunting fades, and the dead return to the mist.|r", "|cffbbbbffStrašení slábne a mrtví se vracejí do mlhy.|r"))
endfunction

function ChaosGhostTick takes nothing returns nothing
    local integer waves
    set chGhostN = chGhostN + 1
    call ChaosGhostHarass()
    set waves = 6 * (1 + ChaosStrOf(9))
    if ModuloInteger(chGhostN, 4) == 1 then
        set chGhostVis = true
        call ChaosGhostSetVisible(true)
    elseif ModuloInteger(chGhostN, 4) == 2 then
        set chGhostVis = false
        call ChaosGhostSetVisible(false)
    endif
    if ModuloInteger(chGhostN, 6) == 0 and chGhostN <= waves then
        call ChaosGhostSpawnWave()
        // the joke, told once: he says his piece, adds one more, and is quiet
        if chGhostJoke == 1 then
            call ChaosSay(ChaosT("|cffbbbbff...and said: \"Don't mind me.\"|r", "|cffbbbbff...a řekl: \"Nenechte se rušit.\"|r"))
        elseif chGhostJoke == 2 then
            call ChaosSay(ChaosT("|cffbbbbff...and after a while added: \"As if I weren't here.\"|r", "|cffbbbbff...po chvíli dodal: \"Jako bych tu nebyl.\"|r"))
        endif
        if chGhostJoke < 3 then
            set chGhostJoke = chGhostJoke + 1
        endif
    endif
    if chGhostN >= 36 then
        call ChaosGhostFade()
        call PauseTimer(chT5)
    endif
endfunction

function ChaosStartGhosts takes nothing returns nothing
    set chGhostN = 0
    set chGhostVis = false
    set chGhostJoke = 1
    call ChaosGhostSpawnWave()
    call ChaosSay(ChaosT("|cffbbbbffEVENT: Invisible ghosts roam these lands, and they covet the hands that labour.|r", "|cffbbbbffUDÁLOST: Touto zemí bloudí neviditelní duchové a touží po rukou, které pracují.|r"))
    call ChaosSay(ChaosT("|cffbbbbffAn invisible ghost, who cannot be heard, arrived...|r", "|cffbbbbffPřišel neviditelný duch, co není slyšet...|r"))
    call TimerStart(chT5, 5.0, true, function ChaosGhostTick)
endfunction

//---------------------------------------------------------------------------
//  Event 10: Roving Beast (a pack of tough wanderers; a bounty on each)
//---------------------------------------------------------------------------
function ChaosRoamCount takes nothing returns integer
    return 8
endfunction

function ChaosRoamKind takes integer k returns integer
    if k == 0 then
        return 'nmdr'
    elseif k == 1 then
        return 'nowk'
    elseif k == 2 then
        return 'nwwd'
    elseif k == 3 then
        return 'ntkc'
    elseif k == 4 then
        return 'nmgd'
    elseif k == 5 then
        return 'nstw'
    elseif k == 6 then
        return 'nehy'
    endif
    return 'ngz4'
endfunction

function ChaosRoamName takes integer k returns string
    if k == 0 then
        return ChaosT("Gorehoof, the Elder Mammoth", "Gorehoof, prastarý mamut")
    elseif k == 1 then
        return ChaosT("Moonfeather, the Great Owlbeast", "Moonfeather, velký Medvýr")
    elseif k == 2 then
        return ChaosT("Frostfang", "Frostfang")
    elseif k == 3 then
        return ChaosT("Chieftain Ulo of the Tuskarr", "Náčelník Ulo z Tuskarrů")
    elseif k == 4 then
        return ChaosT("Skarn, the Magnataur", "Skarn, magnataur")
    elseif k == 5 then
        return ChaosT("Stormshell, the Thunder Lizard", "Stormshell, hromový ještěr")
    elseif k == 6 then
        return ChaosT("Nine-Mouths, the Elder Hydra", "Nine-Mouths, prastará hydra")
    endif
    return ChaosT("Old Gnarlfur", "Starý Gnarlfur")
endfunction

function ChaosRoamSize takes integer k returns real
    if k == 0 then
        return 2.2
    elseif k == 1 then
        return 1.9
    elseif k == 2 then
        return 1.3
    elseif k == 3 then
        return 1.6
    elseif k == 4 then
        return 1.9
    elseif k == 5 then
        return 1.5
    elseif k == 6 then
        return 2.0
    endif
    return 1.8
endfunction

// one signature ability per wandering breed (all passive/creep, no mana
// unless the unit already has a pool)
function ChaosRoamAbility takes integer k returns integer
    if k == 0 then
        return 'Awar'      // Gorehoof, dire mammoth - Pulverize
    elseif k == 1 then
        return 'ACbh'      // Moonfeather, berserk owlbeast - Bash (creep)
    elseif k == 2 then
        return 'Afra'      // Frostfang, white dire wolf - Frost Attack
    elseif k == 3 then
        return 'Afra'      // Chieftain Ulo - Frost Attack (a lone beast gets
                           // nothing from an aura; frost bites for itself)
    elseif k == 4 then
        return 'ACce'      // Skarn, magnataur - Cleaving Attack (creep)
    elseif k == 5 then
        return 'ACah'      // Stormshell, storm wyrm - Thorns Aura (creep)
    elseif k == 6 then
        return 'Apoi'      // Nine-Mouths, elder hydra - Poison Attack
    endif
    return 'ACct'          // Old Gnarlfur - Critical Strike (creep)
endfunction

function ChaosBeastName takes nothing returns string
    local integer n = GetRandomInt(0, 2)
    if n == 0 then
        return ChaosT("the Great Kodo", "Velký kodo")
    elseif n == 1 then
        return ChaosT("Old Silverhorn", "Starý Stříbroparoh")
    endif
    return ChaosT("the Elder Beast", "Prastará bestie")
endfunction

function ChaosBeastReward takes real x, real y returns nothing
    call ChaosDropNamed(x, y, 1)
    call ChaosGoldToAll(100)
    call ChaosSay(ChaosT("|cff88ff88A great beast is brought down - a bounty worth the trouble.|r", "|cff88ff88Velká bestie padla - a odměna stojí za to.|r"))
endfunction

function ChaosIsRoam takes unit u returns boolean
    local integer i = 0
    loop
        exitwhen i > 9
        if chRoam[i] == u then
            return true
        endif
        set i = i + 1
    endloop
    return false
endfunction

function ChaosRoamAlive takes nothing returns integer
    local integer i = 0
    local integer n = 0
    loop
        exitwhen i > 9
        if chRoam[i] != null and GetUnitTypeId(chRoam[i]) != 0 then
            set n = n + 1
        endif
        set i = i + 1
    endloop
    return n
endfunction

function ChaosBeastTick takes nothing returns nothing
    local unit b
    local integer i = 0
    set chBeastN = chBeastN + 1
    loop
        exitwhen i > 9
        set b = chRoam[i]
        if b != null and GetUnitTypeId(b) != 0 then
            if ModuloInteger(chBeastN, 2) == 0 then
                call IssuePointOrder(b, "move", ChaosWildX(), ChaosWildY())
            endif
        endif
        set i = i + 1
    endloop
    set b = null
endfunction

function ChaosRoamPick takes nothing returns integer
    local integer i = 0
    local integer m = 0
    local integer pick
    loop
        exitwhen i >= ChaosRoamCount()
        if not chRoamTaken[i] then
            set m = m + 1
        endif
        set i = i + 1
    endloop
    if m == 0 then
        set i = 0
        loop
            exitwhen i >= ChaosRoamCount()
            set chRoamTaken[i] = false
            set i = i + 1
        endloop
        set m = ChaosRoamCount()
    endif
    set pick = GetRandomInt(1, m)
    set i = 0
    set m = 0
    loop
        exitwhen i >= ChaosRoamCount()
        if not chRoamTaken[i] then
            set m = m + 1
            if m == pick then
                set chRoamTaken[i] = true
                return i
            endif
        endif
        set i = i + 1
    endloop
    return 0
endfunction

function ChaosBeastSpawn takes nothing returns nothing
    local integer st = ChaosStrOf(10)
    local integer i = 0
    local integer slot = -1
    local integer k
    local real cx
    local real cy
    local real sc
    local string nm
    local unit b
    if ChaosRoamAlive() >= ChaosPlayers() + 4 then
        return
    endif
    set i = 0
    loop
        exitwhen i > 9
        if slot == -1 then
            if chRoam[i] == null or GetUnitTypeId(chRoam[i]) == 0 then
                set slot = i
            endif
        endif
        set i = i + 1
    endloop
    if slot == -1 then
        return
    endif
    call ChaosWildAway(1700.0)
    set cx = chSpotX
    set cy = chSpotY
    set k = ChaosRoamPick()
    set nm = ChaosRoamName(k)
    set sc = ChaosRoamSize(k)
    set b = CreateUnit(Player(PLAYER_NEUTRAL_PASSIVE), ChaosRoamKind(k), cx, cy, 270.0)
    call ChaosNosleep(b)
    call ChaosPeaceAdd(b, ChaosNewGroup())
    call BlzSetUnitName(b, nm)
    set chRoam[slot] = b
    // each generation of a breed is about twice the health of the last, so
    // you can read which wave you are fighting off the health bar alone
    call BlzSetUnitMaxHP(b, R2I(1200.0 * I2R(chBeastGen + 1) * sc * (0.85 + 0.05 * I2R(st))))
    call SetUnitLifeBJ(b, GetUnitState(b, UNIT_STATE_MAX_LIFE))
    set sc = sc * (1.0 + 0.15 * I2R(chBeastGen))
    call SetUnitScale(b, sc, sc, sc)
    call SetUnitMoveSpeed(b, 320.0)
    call UnitAddAbility(b, ChaosRoamAbility(k))
    call ChaosApplyPower(b, 10)
    call TriggerRegisterUnitEvent(chTrigDeath, b, EVENT_UNIT_DEATH)
    call ChaosPingAdd(b, 0.0, 0.0, 136, 255, 136)
    set b = null
    call ChaosSay(ChaosT("|cff88ff88A great beast wanders in - " + nm + ".|r", "|cff88ff88Přichází velká bestie - " + nm + ".|r"))
endfunction

function ChaosBeastWave takes nothing returns nothing
    local integer i = 0
    call PauseTimer(chT14)
    // the later batch is the next generation - bigger, and half again as hard
    set chBeastGen = chBeastGen + 1
    loop
        exitwhen i >= chBeastLeft
        call ChaosBeastSpawn()
        set i = i + 1
    endloop
    set chBeastLeft = 0
endfunction

function ChaosStartBeast takes nothing returns nothing
    local integer i = 0
    local integer half = (ChaosPlayers() + 1) / 2
    set chBeastGen = 0
    set i = 0
    loop
        exitwhen i >= ChaosRoamCount()
        set chRoamTaken[i] = false
        set i = i + 1
    endloop
    set chBeastLeft = ChaosPlayers() - half
    call ChaosSay(ChaosT("|cff88ff88EVENT: The wilds stir - big game wanders in.|r", "|cff88ff88UDÁLOST: Divočina se bouří - přichází velká zvěř.|r"))
    loop
        exitwhen i >= half
        call ChaosBeastSpawn()
        set i = i + 1
    endloop
    call TimerStart(chT6, 3.0, true, function ChaosBeastTick)
    if chBeastLeft > 0 then
        call TimerStart(chT14, 60.0, true, function ChaosBeastWave)
    endif
endfunction

//---------------------------------------------------------------------------
//  (camps now live with Event 4 - one event, a pool of camp types)
//---------------------------------------------------------------------------

//---------------------------------------------------------------------------
//  Event 12: Storm (a short, violent murloc raid: night, thunder, one big wave)
//---------------------------------------------------------------------------
function ChaosMurlocClear takes nothing returns nothing
    local integer i = 0
    local group g
    local unit u
    loop
        exitwhen i > 6
        if i == 0 then
            set g = GetUnitsOfTypeIdAll('nmrr')
        elseif i == 1 then
            set g = GetUnitsOfTypeIdAll('nmrl')
        elseif i == 2 then
            set g = GetUnitsOfTypeIdAll('nmrm')
        elseif i == 3 then
            set g = GetUnitsOfTypeIdAll('nmfs')
        elseif i == 4 then
            set g = GetUnitsOfTypeIdAll('nmmu')
        elseif i == 5 then
            set g = GetUnitsOfTypeIdAll('nmpg')
        else
            set g = GetUnitsOfTypeIdAll('nsgn')
        endif
        loop
            set u = FirstOfGroup(g)
            exitwhen u == null
            call GroupRemoveUnit(g, u)
            if GetUnitTypeId(u) != 0 then
                call RemoveUnit(u)
            endif
        endloop
        call DestroyGroup(g)
        set g = null
        set i = i + 1
    endloop
    set u = null
endfunction

function ChaosStormMurloc takes integer hard returns integer
    local integer n = GetRandomInt(0, 2)
    if hard == 1 then
        if n == 0 then
            return 'nmmu'
        elseif n == 1 then
            return 'nmpg'
        endif
        return 'nmfs'
    endif
    if n == 0 then
        return 'nmfs'
    elseif n == 1 then
        return 'nmrm'
    endif
    return 'nmrr'
endfunction

function ChaosBoolInt takes boolean b returns integer
    if b then
        return 1
    endif
    return 0
endfunction

function ChaosStormWave takes nothing returns nothing
    local integer p = 0
    local integer q = 0
    local integer k = 0
    local integer n = 0
    local real cx
    local real cy
    local real bx
    local real by
    local real ang
    local real rad
    local unit u
    local boolean strong
    local boolean hard
    loop
        exitwhen p > 23
        if ChaosIsPlaying(p) then
            set strong = true
            set q = 0
            loop
                exitwhen q >= p
                if ChaosIsPlaying(q) then
                    if IsPlayerAlly(Player(q), Player(p)) then
                        set strong = false
                    endif
                endif
                set q = q + 1
            endloop
            set hard = strong
            if chBlCycle == 1 then
                set hard = true
            endif
            set n = ChaosScale(4, ChaosStrOf(12))
            if strong then
                set n = n + 2
            endif
            if chBlCycle == 1 then
                set n = n + 2
            endif
            set cx = GetStartLocationX(GetPlayerStartLocation(Player(p)))
            set cy = GetStartLocationY(GetPlayerStartLocation(Player(p)))
            set ang = GetRandomReal(0.0, 6.283185)
            set rad = 1700.0 + GetRandomReal(0.0, 600.0)
            set bx = cx + rad * Cos(ang)
            set by = cy + rad * Sin(ang)
            if bx < ChaosMinX() + 600.0 then
                set bx = ChaosMinX() + 600.0
            endif
            if bx > ChaosMaxX() - 600.0 then
                set bx = ChaosMaxX() - 600.0
            endif
            if by < ChaosMinY() + 600.0 then
                set by = ChaosMinY() + 600.0
            endif
            if by > ChaosMaxY() - 600.0 then
                set by = ChaosMaxY() - 600.0
            endif
            call ChaosPingAdd(null, bx, by, 170, 170, 255)
            set k = 0
            loop
                exitwhen k >= n
                set u = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), ChaosStormMurloc(ChaosBoolInt(hard)), bx + GetRandomReal(-420.0, 420.0), by + GetRandomReal(-420.0, 420.0), 0.0)
                call ChaosNosleep(u)
                call ChaosApplyPower(u, 12)
                call IssuePointOrder(u, "attack", cx, cy)
                set u = null
                set k = k + 1
            endloop
            if hard then
                set u = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), 'nsgn', bx, by, 0.0)
                call ChaosNosleep(u)
                call ChaosApplyPower(u, 12)
                call IssuePointOrder(u, "attack", cx, cy)
                set u = null
            endif
        endif
        set p = p + 1
    endloop
endfunction

function ChaosBoltClear takes nothing returns nothing
    local integer i = 0
    loop
        exitwhen i > 3
        if chBolt[i] != null then
            call DestroyLightning(chBolt[i])
            set chBolt[i] = null
        endif
        set i = i + 1
    endloop
endfunction

function ChaosFlash takes nothing returns nothing
    local integer i = 0
    local real ax
    local real ay
    call ChaosBoltClear()
    loop
        exitwhen i > 3
        set ax = ChaosMinX() + GetRandomReal(0.0, ChaosMaxX() - ChaosMinX())
        set ay = ChaosMinY() + GetRandomReal(0.0, ChaosMaxY() - ChaosMinY())
        set chBolt[i] = AddLightningEx("CLPB", true, ax, ay, 900.0, ax + GetRandomReal(-2500.0, 2500.0), ay + GetRandomReal(-2500.0, 2500.0), 900.0)
        set i = i + 1
    endloop
endfunction

function ChaosBlightReward takes nothing returns nothing
    call ChaosDropNamed(ChaosCenterX(), ChaosCenterY(), ChaosNamedCount(12))
    call ChaosGoldToAll(100)
    call ChaosSay(ChaosT("|cffaaffaaThe storm breaks, and leaves something behind at the centre of the world.|r", "|cffaaffaaBouře se zlomila a v srdci světa po sobě něco nechala.|r"))
endfunction

// each lightning strike washes another murloc up beside a base
function ChaosStormDrip takes nothing returns nothing
    local integer p = 0
    local real cx
    local real cy
    local real ang
    local real bx
    local real by
    local unit u
    loop
        exitwhen p > 23
        if ChaosIsPlaying(p) then
            if GetPlayerStartLocation(Player(p)) >= 0 then
                set cx = GetStartLocationX(GetPlayerStartLocation(Player(p)))
                set cy = GetStartLocationY(GetPlayerStartLocation(Player(p)))
                set ang = GetRandomReal(0.0, 6.283185)
                set bx = cx + (1450.0 + GetRandomReal(0.0, 500.0)) * Cos(ang)
                set by = cy + (1450.0 + GetRandomReal(0.0, 500.0)) * Sin(ang)
                if bx < ChaosMinX() + 600.0 then
                    set bx = ChaosMinX() + 600.0
                endif
                if bx > ChaosMaxX() - 600.0 then
                    set bx = ChaosMaxX() - 600.0
                endif
                if by < ChaosMinY() + 600.0 then
                    set by = ChaosMinY() + 600.0
                endif
                if by > ChaosMaxY() - 600.0 then
                    set by = ChaosMaxY() - 600.0
                endif
                set u = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), ChaosStormMurloc(0), bx + GetRandomReal(-300.0, 300.0), by + GetRandomReal(-300.0, 300.0), 0.0)
                call ChaosNosleep(u)
                call ChaosApplyPower(u, 12)
                call IssuePointOrder(u, "attack", cx, cy)
                set u = null
            endif
        endif
        set p = p + 1
    endloop
endfunction

// nudge any storm murloc that has gone idle back at the nearest base, so the
// raid stays one tide instead of a few stragglers left at the waterline.
// Only touches units with no current order, so a murloc mid-fight is left alone.
function ChaosMurlocMarch takes nothing returns nothing
    local integer i = 0
    local integer p
    local group g
    local unit u
    local real ux
    local real uy
    local real bx
    local real by
    local real dx
    local real dy
    local real d
    local real best
    loop
        exitwhen i > 6
        if i == 0 then
            set g = GetUnitsOfTypeIdAll('nmrr')
        elseif i == 1 then
            set g = GetUnitsOfTypeIdAll('nmrl')
        elseif i == 2 then
            set g = GetUnitsOfTypeIdAll('nmrm')
        elseif i == 3 then
            set g = GetUnitsOfTypeIdAll('nmfs')
        elseif i == 4 then
            set g = GetUnitsOfTypeIdAll('nmmu')
        elseif i == 5 then
            set g = GetUnitsOfTypeIdAll('nmpg')
        else
            set g = GetUnitsOfTypeIdAll('nsgn')
        endif
        loop
            set u = FirstOfGroup(g)
            exitwhen u == null
            call GroupRemoveUnit(g, u)
            if GetUnitTypeId(u) != 0 then
                if GetUnitCurrentOrder(u) == 0 then
                    set ux = GetUnitX(u)
                    set uy = GetUnitY(u)
                    set best = 999999.0
                    set bx = ux
                    set by = uy
                    set p = 0
                    loop
                        exitwhen p > 23
                        if ChaosIsPlaying(p) then
                            if GetPlayerStartLocation(Player(p)) >= 0 then
                                set dx = GetStartLocationX(GetPlayerStartLocation(Player(p))) - ux
                                set dy = GetStartLocationY(GetPlayerStartLocation(Player(p))) - uy
                                set d = dx * dx + dy * dy
                                if d < best then
                                    set best = d
                                    set bx = GetStartLocationX(GetPlayerStartLocation(Player(p)))
                                    set by = GetStartLocationY(GetPlayerStartLocation(Player(p)))
                                endif
                            endif
                        endif
                        set p = p + 1
                    endloop
                    call IssuePointOrder(u, "attack", bx, by)
                endif
            endif
        endloop
        call DestroyGroup(g)
        set g = null
        set i = i + 1
    endloop
    set u = null
endfunction

function ChaosBlTick takes nothing returns nothing
    set chBlTick = chBlTick + 1
    if chBlTick == 1 then
        // the omen: the sky darkens, but the weather is still kind
        call ChaosNightOn()
    elseif chBlTick == 5 then
        // the storm itself arrives here, not at the warning, so the change is
        // visible - heavy rain, and the raid kept marching so none is left behind
        if chBlWeather == null then
            set chBlWeather = AddWeatherEffect(Rect(ChaosMinX() - 3000.0, ChaosMinY() - 3000.0, ChaosMaxX() + 3000.0, ChaosMaxY() + 3000.0), 'RAhr')
            call EnableWeatherEffect(chBlWeather, true)
        endif
        call TimerStart(chT7, 4.0, true, function ChaosMurlocMarch)
        call ChaosSay(ChaosT("|cffbbbbffThe storm has voices in it.|r", "|cffbbbbffV bouři jsou slyšet hlasy.|r"))
    elseif chBlTick == 9 then
        call ChaosStormWave()
        call ChaosSay(ChaosT("|cffbbbbffThe sea is coming.|r", "|cffbbbbffMoře přichází.|r"))
    elseif chBlTick > 9 and chBlTick < 30 then
        if ModuloInteger(chBlTick - 9, 4) == 2 then
            call ChaosFlash()
            call ChaosStormDrip()
        endif
    endif
    if chBlTick >= 30 then
        call PauseTimer(chT8)
        call PauseTimer(chT7)
        if chBlWeather != null then
            call RemoveWeatherEffect(chBlWeather)
            set chBlWeather = null
        endif
        call ChaosMurlocClear()
        call ChaosBoltClear()
        call ChaosNightOff()
        call ChaosBusyEnd()
        call ChaosSay(ChaosT("|cffaaffaaThe sky is clear, and the sea takes back what it lent.|r", "|cffaaffaaNebe se vyjasňuje a moře si bere zpět, co půjčilo.|r"))
        call ChaosBlightReward()
    endif
endfunction

function ChaosStartBlight takes nothing returns nothing
    set chBlPhase = 0
    set chBlTick = 0
    set chBlCycle = 0
    call ChaosSay(ChaosT("|cffbbbbffEVENT: A storm is coming.|r", "|cffbbbbffUDÁLOST: Přichází bouře.|r"))
    call TimerStart(chT8, 1.0, true, function ChaosBlTick)
endfunction

//---------------------------------------------------------------------------
//  Event payoffs (vanilla drops)
//---------------------------------------------------------------------------
function ChaosGateSpoils takes real x, real y returns nothing
    call ChaosDropNamed(x, y, ChaosNamedCount(1))
    call ChaosSay(ChaosT("|cffff4040A gate falls, and something clatters out of it.|r", "|cffff4040Brána padá a něco z ní vypadává.|r"))
endfunction

function ChaosStormReward takes real x, real y returns nothing
    if chStormPaid then
        return
    endif
    set chStormPaid = true
    call ChaosDropNamed(x, y, ChaosNamedCount(2))
    call ChaosGoldToAll(100)
    call ChaosSay(ChaosT("|cffbbbbffThe storm breaks, and the sky pays its debt.|r", "|cffbbbbffBouře se láme a nebe splácí svůj dluh.|r"))
endfunction

function ChaosSealReward takes real x, real y returns nothing
    call ChaosDropNamed(x, y, ChaosNamedCount(5))
    call ChaosGoldToAll(100)
    call ChaosSay(ChaosT("|cffff6600The shrine is shattered, and what it hoarded is yours.|r", "|cffff6600Svatyně je rozbita a to, co skrývala, je tvoje.|r"))
endfunction


function ChaosDragonReward takes real x, real y returns nothing
    call ChaosDropNamed(x, y, ChaosNamedCount(6))
    call CreateItem('rde4', x - 100.0, y)
    call ChaosGoldToAll(100)
    call ChaosSay(ChaosT("|cff00ffffThe dragon falls, and its hoard spills out.|r", "|cff00ffffDrak padá a jeho poklad se vysypává.|r"))
endfunction

//---------------------------------------------------------------------------
//  UI visibility
//---------------------------------------------------------------------------
function ChaosShowMain takes boolean v returns nothing
    call BlzFrameSetVisible(chBtnStorm, v)
    call BlzFrameSetVisible(chBtnCaravan, v)
    call BlzFrameSetVisible(chBtnAwaken, v)
    call BlzFrameSetVisible(chBtnDragon, v)
    call BlzFrameSetVisible(chBtnDiablo, v)
    call BlzFrameSetVisible(chBtnAngels, v)
    call BlzFrameSetVisible(chBtnGhosts, v)
    call BlzFrameSetVisible(chBtnHerd, v)
    call BlzFrameSetVisible(chBtnBlight, v)
    call BlzFrameSetVisible(chBtnRandom, v)
    call BlzFrameSetVisible(chBtnAuto, v)
    call BlzFrameSetVisible(chBtnStop, v)
    call BlzFrameSetVisible(chBtnTriggers, v)
    call BlzFrameSetVisible(chBtnElim, v)
    call BlzFrameSetVisible(chBtnLang, v)
    call BlzFrameSetVisible(chBtnBrew, v)
    call BlzFrameSetVisible(chBtnLog, v)
    call BlzFrameSetVisible(chBtnStats, v)
    call BlzFrameSetVisible(chBtnReveal, v)
    call BlzFrameSetVisible(chBtnGoblin, v)
    call BlzFrameSetVisible(chBtnClose, v)
endfunction

function ChaosShowSub takes boolean v returns nothing
    call BlzFrameSetVisible(chSubTitle, v)
    call BlzFrameSetVisible(chBtnPower, v)
    call BlzFrameSetVisible(chBtnStrength, v)
    call BlzFrameSetVisible(chBtnEnable, v)
    call BlzFrameSetVisible(chBtnStart, v)
    call BlzFrameSetVisible(chBtnBack, v)
endfunction

function ChaosSyncUI takes nothing returns nothing
    local boolean ctl = (not chCreatorOnly) or (GetLocalPlayer() == chCreator)
    call BlzFrameSetVisible(chBtnOpen, ctl)
    call ChaosShowMain(chMenu == 1)
    call ChaosShowSub(chMenu == 2)
    if chMenu == 2 then
        if chMenuEvent == 0 then
            call BlzFrameSetVisible(chBtnStrength, false)
            call BlzFrameSetVisible(chBtnEnable, false)
            call BlzFrameSetVisible(chBtnPower, false)
        endif
    endif
endfunction

function ChaosUIUpdate takes nothing returns nothing
    if chBtnAuto != null then
        call BlzFrameSetText(chBtnAuto, ChaosAutoLabel())
    endif
    if chBtnTriggers != null then
        call BlzFrameSetText(chBtnTriggers, ChaosTrigLabel())
    endif
    if chBtnElim != null then
        call BlzFrameSetText(chBtnElim, ChaosElimLabel())
    endif
    if chBtnLang != null then
        call BlzFrameSetText(chBtnLang, ChaosLangLabel())
    endif
endfunction

function ChaosOpenMenu takes integer e returns nothing
    set chMenuEvent = e
    set chMenu = 2
    if e == 0 then
        call BlzFrameSetText(chSubTitle, ChaosT("Roll a random event?", "Náhodná událost?"))
        call BlzFrameSetText(chBtnStart, ChaosT("Roll now", "Zatočit"))
    else
        call BlzFrameSetText(chSubTitle, ChaosEventName(e))
        call BlzFrameSetText(chBtnStrength, ChaosT("Strength: ", "Síla: ") + ChaosStrLabel(chStr[e]))
        call BlzFrameSetText(chBtnPower, ChaosPowerLabel(e))
        call BlzFrameSetText(chBtnLog, ChaosLogLabel())
        call BlzFrameSetText(chBtnReveal, ChaosRevealLabel())
        call BlzFrameSetText(chBtnEnable, ChaosT("Auto/Random: ", "Auto/Náhoda: ") + ChaosOnOff(chEnabled[e]))
        call BlzFrameSetText(chBtnStart, ChaosT("Start now", "Spustit"))
    endif
    call ChaosSyncUI()
endfunction

function ChaosRelabel takes nothing returns nothing
    call BlzFrameSetText(chBtnStorm, ChaosEventShort(2))
    call BlzFrameSetText(chBtnCaravan, ChaosEventShort(3))
    call BlzFrameSetText(chBtnAwaken, ChaosEventShort(5))
    call BlzFrameSetText(chBtnDragon, ChaosEventShort(6))
    call BlzFrameSetText(chBtnDiablo, ChaosEventShort(7))
    call BlzFrameSetText(chBtnAngels, ChaosEventShort(8))
    call BlzFrameSetText(chBtnGhosts, ChaosEventShort(9))
    call BlzFrameSetText(chBtnHerd, ChaosEventShort(10))
    call BlzFrameSetText(chBtnBlight, ChaosEventShort(12))
    call BlzFrameSetText(chBtnBrew, ChaosEventShort(4))
    call BlzFrameSetText(chBtnLog, ChaosLogLabel())
    call BlzFrameSetText(chBtnReveal, ChaosRevealLabel())
    call BlzFrameSetText(chBtnGoblin, ChaosEventShort(13))
    call BlzFrameSetText(chBtnOpen, ChaosT("Events", "Události"))
    call BlzFrameSetText(chBtnRandom, ChaosT("Random", "Náhodně"))
    call BlzFrameSetText(chBtnStop, ChaosT("Stop", "Stop"))
    call BlzFrameSetText(chBtnClose, ChaosT("Close", "Zavřít"))
    call BlzFrameSetText(chSubTitle, ChaosT("Event", "Událost"))
    call BlzFrameSetText(chBtnBack, ChaosT("Back", "Zpět"))
    call ChaosUIUpdate()
    if chMenu == 2 then
        call ChaosOpenMenu(chMenuEvent)
    endif
endfunction

//---------------------------------------------------------------------------
//  Dispatch / triggers
//---------------------------------------------------------------------------
// deepest purse on the board (playing, non-observer, with a base)
function ChaosRichestPlayer takes nothing returns integer
    local integer i = 0
    local integer best = -1
    local integer g
    local integer bg = -1
    loop
        exitwhen i > 23
        if ChaosIsPlaying(i) then
            if not IsPlayerObserver(Player(i)) then
                if GetPlayerStartLocation(Player(i)) >= 0 then
                    set g = GetPlayerState(Player(i), PLAYER_STATE_RESOURCE_GOLD)
                    if g > bg then
                        set bg = g
                        set best = i
                    endif
                endif
            endif
        endif
        set i = i + 1
    endloop
    return best
endfunction

// Drop a mob in one tight heap at (dx,dy) and send it at the base (bx,by):
// the whole crew lands together instead of scattered around a wide circle.
function ChaosGoblinMob takes integer id, integer n, real dx, real dy, real bx, real by returns nothing
    local integer i = 0
    local real ang
    local real r
    local unit u
    loop
        exitwhen i >= n
        set ang = GetRandomReal(0.0, 6.283185)
        set r = GetRandomReal(0.0, 140.0)
        set u = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), id, dx + r * Cos(ang), dy + r * Sin(ang), 0.0)
        if u != null then
            call ChaosNosleep(u)
            call ChaosApplyPower(u, 13)
            call IssuePointOrder(u, "attack", bx, by)
        endif
        set u = null
        set i = i + 1
    endloop
endfunction


// A low-level Tinker to lead the raid, his Cluster Rockets already levelled.
function ChaosGoblinTinker takes real dx, real dy, real bx, real by returns nothing
    local unit u = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), 'Ntin', dx, dy, 270.0)
    if u == null then
        return
    endif
    call ChaosNosleep(u)
    call ChaosApplyPower(u, 13)
    // rank 3 of a basic ability needs hero level 5 - at level 4 the third
    // SelectHeroSkill is silently rejected, so level him to 5
    call SetHeroLevel(u, 5, false)
    call SelectHeroSkill(u, 'ANcs')
    call SelectHeroSkill(u, 'ANcs')
    call SelectHeroSkill(u, 'ANcs')
    call IssuePointOrder(u, "attack", bx, by)
    set u = null
endfunction

// the ground crew, unloaded in one heap once the zeppelins have arrived:
// shredders, hired ogres and troll spears, led by the Tinker - and no sappers
function ChaosGoblinsLand takes nothing returns nothing
    call ChaosGoblinMob('ngir', 3, chGobX, chGobY, chGobBX, chGobBY)
    call ChaosGoblinMob('nogr', 2, chGobX, chGobY, chGobBX, chGobBY)
    call ChaosGoblinMob('nftt', 2, chGobX, chGobY, chGobBX, chGobBY)
    call ChaosGoblinTinker(chGobX, chGobY, chGobBX, chGobBY)
endfunction

function ChaosStartGoblins takes nothing returns nothing
    local integer p = ChaosRichestPlayer()
    local real bx
    local real by
    local real dx
    local real dy
    local real ang
    local integer i = 0
    local unit u
    if p < 0 then
        return
    endif
    set bx = GetStartLocationX(GetPlayerStartLocation(Player(p)))
    set by = GetStartLocationY(GetPlayerStartLocation(Player(p)))
    // the drop zone, just off the base: the aircraft converge on it
    set ang = GetRandomReal(0.0, 6.283185)
    set dx = bx + 650.0 * Cos(ang)
    set dy = by + 650.0 * Sin(ang)
    // six zeppelins sweep in overhead
    loop
        exitwhen i >= 6
        set u = CreateUnit(Player(PLAYER_NEUTRAL_AGGRESSIVE), 'nzep', dx + 1500.0 * Cos(ang) + GetRandomReal(-250.0, 250.0), dy + 1500.0 * Sin(ang) + GetRandomReal(-250.0, 250.0), 0.0)
        if u != null then
            call ChaosNosleep(u)
            call ChaosApplyPower(u, 13)
            call IssuePointOrder(u, "move", dx, dy)
            call UnitApplyTimedLife(u, 'BTLF', 45.0)
        endif
        set u = null
        set i = i + 1
    endloop
    // the crew comes down after the aircraft are overhead
    set chGobX = dx
    set chGobY = dy
    set chGobBX = bx
    set chGobBY = by
    call TimerStart(chT11, 5.0, false, function ChaosGoblinsLand)
    call ChaosPingAdd(null, bx, by, 255, 176, 64)
    call ChaosSay(ChaosT("|cffffb040EVENT: Goblins smell gold - a raid falls on ", "|cffffb040UDÁLOST: Goblini cítí zlato - nájezd dopadá na ") + GetPlayerName(Player(p)) + ".|r")
endfunction

function ChaosFireEvent takes integer e returns nothing
    set chLastEv = chElapsed
    call ChaosSkirmishClear()
    call ChaosPingClear()
    call TimerStart(chT17, 30.0, false, function ChaosPingTick)
    set chLastEvent = e
    set chFired = chFired + 1
    set chEsc = 1 + chFired / 4
    if chEsc > 3 then
        set chEsc = 3
    endif
    set chBusy = true
    set chSchedN = 0
    call TimerStart(chT12, I2R(ChaosBusyFor(e)), false, function ChaosBusyEnd)
    call ChaosDbg(ChaosT("|cffcc99ff[events] event ", "|cffcc99ff[events] událost ") + ChaosEventName(e) + ChaosT(" starts (busy ", " začíná (busy ") + I2S(ChaosBusyFor(e)) + "s)")
    if e == 1 then
        call ChaosStartPortal()
    elseif e == 2 then
        call ChaosStartStorm()
    elseif e == 3 then
        call ChaosStartCaravan()
    elseif e == 4 then
        call ChaosStartCamps()
    elseif e == 5 then
        call ChaosStartAwaken()
    elseif e == 6 then
        call ChaosStartDragon()
    elseif e == 7 then
        call ChaosStartDiablo()
    elseif e == 8 then
        call ChaosStartSkirmish()
    elseif e == 9 then
        call ChaosStartGhosts()
    elseif e == 10 then
        call ChaosStartBeast()
    elseif e == 12 then
        call ChaosStartBlight()
    elseif e == 13 then
        call ChaosStartGoblins()
    endif
endfunction

function ChaosWeight takes integer e returns integer
    return 1
endfunction

function ChaosTierOf takes integer e returns integer
    // 1 = safe (can open the game), 2 = medium, 3 = tough (late only)
    // safe: camp(4), roost(6), skirmish(8), beast(10)  (only 4, so all open the game)
    // tough: inferno(2), lord of terror(7), haunted ghosts(9)
    if e == 4 or e == 6 or e == 8 or e == 10 then
        return 1
    elseif e == 2 or e == 7 or e == 9 then
        return 3
    endif
    return 2
endfunction

function ChaosPoolRemove takes integer idx returns nothing
    loop
        exitwhen idx >= chPoolN
        set chPool[idx] = chPool[idx + 1]
        set idx = idx + 1
    endloop
    set chPoolN = chPoolN - 1
endfunction

function ChaosPoolRefill takes nothing returns nothing
    local integer i = 1
    local integer k
    local integer j
    local integer tmp
    set chPoolN = 0
    loop
        exitwhen i > 13
        if chEnabled[i] then
            set k = 1
            loop
                exitwhen k > ChaosWeight(i)
                set chPoolN = chPoolN + 1
                set chPool[chPoolN] = i
                set k = k + 1
            endloop
        endif
        set i = i + 1
    endloop
    set i = chPoolN
    loop
        exitwhen i < 2
        set j = GetRandomInt(1, i)
        set tmp = chPool[i]
        set chPool[i] = chPool[j]
        set chPool[j] = tmp
        set i = i - 1
    endloop
endfunction

function ChaosPoolDraw takes integer tier returns integer
    local integer i
    local integer e
    if chPoolN <= 0 then
        call ChaosPoolRefill()
    endif
    set i = 1
    loop
        exitwhen i > chPoolN
        set e = chPool[i]
        if not chEnabled[e] then
            call ChaosPoolRemove(i)
        elseif tier == 0 or ChaosTierOf(e) == tier then
            call ChaosPoolRemove(i)
            return e
        else
            set i = i + 1
        endif
    endloop
    set i = 1
    loop
        exitwhen i > chPoolN
        set e = chPool[i]
        call ChaosPoolRemove(i)
        if chEnabled[e] then
            return e
        endif
    endloop
    return 0
endfunction

function ChaosPoolPeek takes integer tier returns integer
    local integer i = 1
    local integer e
    if chPoolN <= 0 then
        call ChaosPoolRefill()
    endif
    loop
        exitwhen i > chPoolN
        set e = chPool[i]
        if chEnabled[e] then
            if tier == 0 or ChaosTierOf(e) == tier then
                return e
            endif
        endif
        set i = i + 1
    endloop
    set i = 1
    loop
        exitwhen i > chPoolN
        set e = chPool[i]
        if chEnabled[e] then
            return e
        endif
        set i = i + 1
    endloop
    return 0
endfunction

function ChaosRandomPick takes nothing returns integer
    return ChaosPoolDraw(0)
endfunction

function ChaosTierForCount takes integer c returns integer
    if c <= 4 then
        return 1
    elseif ModuloInteger(c - 5, 3) == 0 then
        return 3
    endif
    return 0
endfunction

function ChaosStats takes nothing returns nothing
    local integer i = 0
    local integer camps = 0
    local integer mins
    local string nexts = "?"
    local integer nx = ChaosPoolPeek(ChaosTierForCount(chAutoCount + 1))
    if nx > 0 then
        set nexts = ChaosEventName(nx)
    endif
    loop
        exitwhen i > 3
        if chCamps[i] != null and GetUnitTypeId(chCamps[i]) != 0 then
            set camps = camps + 1
        endif
        set i = i + 1
    endloop
    set mins = chElapsed / 60
    call ChaosSay(ChaosT("--- Melee Events stats ---", "--- Melee Events statistiky ---"))
    call ChaosSay(ChaosT("Elapsed ", "Uplynuto ") + I2S(mins) + ChaosT(" min    events fired ", " min    událostí ") + I2S(chFired))
    call ChaosSay(ChaosT("units spawned ", "vytvořených jednotek ") + I2S(chStatUnits) + ChaosT("    bag ", "    v osudí ") + I2S(chPoolN))
    call ChaosSay(ChaosT("next: ", "další: ") + nexts + ChaosT("    auto: ", "    auto: ") + ChaosAutoLabel())
    call ChaosSay(ChaosT("camps ", "táborů ") + I2S(camps) + ChaosT("    beasts ", "    bestií ") + I2S(ChaosRoamAlive()))
    if chBusy then
        call ChaosSay(ChaosT("(an event is running)", "(běží událost)"))
    endif
endfunction

function ChaosDumpFile takes nothing returns nothing
    local integer i = 0
    call PreloadGenClear()
    call PreloadGenStart()
    loop
        exitwhen i >= chLogN
        call Preload(chLogLine[i])
        set i = i + 1
    endloop
    call PreloadGenEnd("EventsLog.txt")
endfunction

function ChaosDump takes nothing returns nothing
    call ChaosDumpFile()
    call ChaosSay(ChaosT("|cffcc99ffEvents log written as EventsLog.txt - look in your Warcraft III folder or Documents\\Warcraft III\\CustomMapData|r", "|cffcc99ffLog událostí zapsán jako EventsLog.txt - hledej ve složce Warcraft III nebo Documents\\Warcraft III\\CustomMapData|r"))
endfunction

// players get a dump the moment they win or lose; observers rely on the tick
function ChaosEndDump takes nothing returns nothing
    if GetTriggerPlayer() == GetLocalPlayer() then
        call ChaosLogAdd(ChaosT("|cff44ff44--- you won ---|r", "|cff44ff44--- vyhrál jsi ---|r"))
        call ChaosDumpFile()
    endif
endfunction

function ChaosEndDumpLose takes nothing returns nothing
    if GetTriggerPlayer() == GetLocalPlayer() then
        call ChaosLogAdd(ChaosT("|cffff4444--- you were defeated ---|r", "|cffff4444--- byl jsi poražen ---|r"))
        call ChaosDumpFile()
    endif
endfunction


function ChaosAnnounceNext takes integer secs returns nothing
    local integer e = ChaosPoolPeek(ChaosTierForCount(chAutoCount + 1))
    if e == 0 then
        return
    endif
    if secs >= 120 then
        call ChaosSay(ChaosT("|cffcc99ffNext event: ", "|cffcc99ffDalší událost: ") + ChaosEventName(e) + ChaosT(" - in about ", " - asi za ") + I2S(secs / 60) + ChaosT(" min.", " min."))
    else
        call ChaosSay(ChaosT("|cffcc99ffNext event: ", "|cffcc99ffDalší událost: ") + ChaosEventName(e) + ChaosT(" - in about ", " - asi za ") + I2S(secs) + ChaosT("s.", "s."))
    endif
endfunction

function ChaosAutoEvent takes nothing returns nothing
    local integer e
    set chAutoCount = chAutoCount + 1
    set e = ChaosPoolDraw(ChaosTierForCount(chAutoCount))
    if e == 0 then
        return
    endif
    call ChaosFireEvent(e)
    call ChaosAnnounceNext(ChaosLevelSecs())
endfunction

function ChaosFireRandom takes nothing returns nothing
    local integer e = ChaosRandomPick()
    if e == 0 then
        call ChaosSay(ChaosT("|cffcc99ffAll events are disabled for auto/random.|r", "|cffcc99ffVšechny události jsou pro auto/náhodu vypnuté.|r"))
        return
    endif
    call ChaosFireEvent(e)
endfunction

function ChaosKey takes nothing returns nothing
    if chMenu == 0 then
        set chMenu = 1
    else
        set chMenu = 0
    endif
    call ChaosUIUpdate()
    call ChaosSyncUI()
endfunction


function ChaosStopAll takes nothing returns nothing
    call PauseTimer(chT1)
    call PauseTimer(chT2)
    call PauseTimer(chT8)
    call PauseTimer(chT7)
    call ChaosNightOff()
    call ChaosBusyEnd()
    if chWeather != null then
        call RemoveWeatherEffect(chWeather)
        set chWeather = null
    endif
    if chBlWeather != null then
        call RemoveWeatherEffect(chBlWeather)
        set chBlWeather = null
    endif
    call ChaosBoltClear()
    call ChaosMurlocClear()
    call ChaosSay(ChaosT("|cffcc99ffMelee Events: active spawners stopped|r", "|cffcc99ffMelee Events: aktivní zdroje zastaveny|r"))
endfunction

//  (ChaosUIUpdate is defined earlier, with the other UI helpers)

function ChaosUnitTargeted takes nothing returns nothing
    local unit t = GetSpellTargetUnit()
    local unit a
    local integer c = 0
    if t == null then
        return
    endif
    loop
        exitwhen c > 63
        if chPeace[c] == t then
            set a = GetSpellAbilityUnit()
            if a != null then
                if GetPlayerController(GetOwningPlayer(a)) == MAP_CONTROL_USER then
                    call ChaosCampFlip(t)
                endif
            endif
            set a = null
            set t = null
            return
        endif
        set c = c + 1
    endloop
    set t = null
endfunction

function ChaosUnitDamaged takes nothing returns nothing
    local unit t = GetTriggerUnit()
    local unit src
    local integer i = 0
    local integer c = 0
    local boolean isHerd = false
    local real ax
    local real ay
    local real dx
    local real dy
    loop
        exitwhen c > 63
        if chPeace[c] == t then
            set src = GetEventDamageSource()
            if BlzGetEventIsAttack() then
                if src != null then
                    if GetPlayerController(GetOwningPlayer(src)) == MAP_CONTROL_USER then
                        call ChaosCampFlip(t)
                    endif
                endif
            endif
            set src = null
            set t = null
            return
        endif
        set c = c + 1
    endloop
    if t == chSeal and not chAwake then
        set chAwake = true
        call ChaosAwakenNow()
    else
        loop
            exitwhen i >= chHerdN
            if t == chHerd[i] then
                set isHerd = true
            endif
            set i = i + 1
        endloop
        if isHerd and GetEventDamage() > 0.0 then
            set src = GetEventDamageSource()
            if src != null then
                if GetUnitTypeId(t) == 'nder' then
                    set ax = GetUnitX(t)
                    set ay = GetUnitY(t)
                    set dx = ax - GetUnitX(src)
                    set dy = ay - GetUnitY(src)
                    call IssuePointOrder(t, "move", ax + dx * 4.0, ay + dy * 4.0)
                else
                    call IssueTargetOrder(t, "attack", src)
                endif
            endif
            set src = null
        endif
    endif
    set t = null
endfunction

function ChaosUnitDied takes nothing returns nothing
    local unit t = GetTriggerUnit()
    local integer i = 0
    local integer j = 0
    local integer alive = 0
    local boolean isWl = false
    local real x
    local real y
    if t == null then
        return
    endif
    set x = GetUnitX(t)
    set y = GetUnitY(t)
    if ChaosIsMule(t) then
        call ChaosMuleReward(t)
    elseif t == chBoss then
        call ChaosBossReward()
    elseif t == chSeal then
        call ChaosSealReward(x, y)
    elseif t == chDragon then
        call ChaosDragonReward(x, y)
    elseif ChaosIsRoam(t) then
        call ChaosBeastReward(x, y)
    elseif ChaosIsCamp(t) then
        call ChaosCampReward(x, y)
    endif
    set i = 0
    loop
        exitwhen i > 2
        if t == chGate[i] then
            call ChaosGateSpoils(x, y)
        endif
        set i = i + 1
    endloop
    set i = 0
    loop
        exitwhen i >= chWlN
        if t == chWl[i] then
            set isWl = true
        endif
        set i = i + 1
    endloop
    if isWl then
        set j = 0
        loop
            exitwhen j >= chWlN
            if chWl[j] != null and chWl[j] != t and GetUnitTypeId(chWl[j]) != 0 then
                set alive = alive + 1
            endif
            set j = j + 1
        endloop
        if alive == 0 then
            call ChaosStormReward(x, y)
        endif
    endif
    set t = null
endfunction

function ChaosCommand takes nothing returns nothing
    local string s = StringCase(GetEventPlayerChatString(), false)
    if SubString(s, 0, 6) == "-chaos" then
        set s = "-events" + SubString(s, 6, StringLength(s))
    endif
    if s == "-events cz" then
        set chLang = 1
        call ChaosRelabel()
        call ChaosSay("|cffcc99ffJazyk: čeština|r")
        return
    elseif s == "-events en" then
        set chLang = 0
        call ChaosRelabel()
        call ChaosSay("|cffcc99ffLanguage: English|r")
        return
    endif
    if chCreatorOnly and GetTriggerPlayer() != chCreator then
        call DisplayTextToPlayer(GetTriggerPlayer(), 0.0, 0.0, ChaosT("|cffcc99ffOnly the host may control Melee Events.|r", "|cffcc99ffMelee Events smí ovládat jen hostitel.|r"))
        return
    endif
    if s == "-events inferno" then
        call ChaosFireEvent(2)
    elseif s == "-events caravan" then
        call ChaosFireEvent(3)
    elseif s == "-events brew" or s == "-events camp" then
        call ChaosFireEvent(4)
    elseif s == "-events awaken" then
        call ChaosFireEvent(5)
    elseif s == "-events dragon" then
        call ChaosFireEvent(6)
    elseif s == "-events diablo" or s == "-events terror" then
        call ChaosFireEvent(7)
    elseif s == "-events skirmish" or s == "-events angels" then
        call ChaosFireEvent(8)
    elseif s == "-events ghosts" then
        call ChaosFireEvent(9)
    elseif s == "-events beast" or s == "-events roam" then
        call ChaosFireEvent(10)
    elseif s == "-events storm" then
        call ChaosFireEvent(12)
    elseif s == "-events goblin" or s == "-events raid" then
        call ChaosFireEvent(13)
    elseif s == "-events auto" then
        call ChaosAutoAdvance()
        call ChaosUIUpdate()
        call ChaosSay("|cffcc99ffEvents auto: " + ChaosAutoLabel() + "|r")
    elseif s == "-events on" then
        set chAutoState = 2
        set chAuto = true
        set chLevel = 2
        call ChaosUIUpdate()
        call ChaosSay(ChaosT("|cffcc99ffEvents auto ON (normal)|r", "|cffcc99ffEvents auto ZAP (normální)|r"))
    elseif s == "-events off" then
        set chAutoState = 0
        set chAuto = false
        call ChaosUIUpdate()
        call ChaosSay(ChaosT("|cffcc99ffEvents auto OFF - manual only|r", "|cffcc99ffEvents auto VYP - jen ručně|r"))
    elseif s == "-events slow" then
        set chAutoState = 1
        set chAuto = true
        set chLevel = 1
        call ChaosUIUpdate()
        call ChaosSay(ChaosT("|cffcc99ffEvents level: slow (~3 min)|r", "|cffcc99ffEvents tempo: pomalé (~3 min)|r"))
    elseif s == "-events normal" then
        set chAutoState = 2
        set chAuto = true
        set chLevel = 2
        call ChaosUIUpdate()
        call ChaosSay(ChaosT("|cffcc99ffEvents level: normal (~2 min)|r", "|cffcc99ffEvents tempo: normální (~2 min)|r"))
    elseif s == "-events fast" then
        set chAutoState = 3
        set chAuto = true
        set chLevel = 3
        call ChaosUIUpdate()
        call ChaosSay(ChaosT("|cffcc99ffEvents level: fast (~90s)|r", "|cffcc99ffEvents tempo: rychlé (~90 s)|r"))
    elseif s == "-events host" then
        set chCreatorOnly = not chCreatorOnly
        call ChaosUIUpdate()
        call ChaosSyncUI()
        call ChaosSay(ChaosT("|cffcc99ffEvents triggers: ", "|cffcc99ffEvents spouští: ") + ChaosTrigLabel() + "|r")
    elseif s == "-events elim" then
        set chOnElim = not chOnElim
        call ChaosUIUpdate()
        call ChaosSay(ChaosT("|cffcc99ffEvents on elimination: ", "|cffcc99ffEvents při vyřazení: ") + ChaosElimLabel() + "|r")
    elseif s == "-events lang" then
        if chLang == 1 then
            set chLang = 0
        else
            set chLang = 1
        endif
        call ChaosRelabel()
        call ChaosSay(ChaosT("|cffcc99ffLanguage: English|r", "|cffcc99ffJazyk: čeština|r"))
    elseif s == "-events dump" then
        call ChaosDump()
    elseif s == "-events reveal" then
        set chReveal = not chReveal
        call ChaosRevealSet(chReveal)
        call ChaosUIUpdate()
    elseif s == "-events stats" then
        call ChaosStats()
    elseif s == "-events stop" then
        call ChaosStopAll()
    elseif s == "-events help" then
        call ChaosSay(ChaosT("|cffcc99ffMelee Events: -events (random) | -events inferno/caravan/brew/awaken/dragon/diablo/skirmish/ghosts/beast/storm/goblin | -events auto | -events on/off | -events host | -events elim | -events lang | -events stop | -events stats/dump | F6 = open menu|r", "|cffcc99ffMelee Events: -events (náhodně) | -events inferno/caravan/brew/awaken/dragon/diablo/skirmish/ghosts/beast/storm/goblin | -events auto | -events on/off | -events host | -events elim | -events lang | -events stats/dump | F6 = otevřít menu|r"))
    else
        call ChaosFireRandom()
    endif
endfunction

function ChaosDialogClick takes nothing returns nothing
    local button b = GetClickedButton()
    if b == chBtnOn then
        set chAuto = true
        call ChaosUIUpdate()
        call ChaosSay("|cffcc99ffEvents auto ON (level " + I2S(chLevel) + ")|r")
    elseif b == chBtnOff then
        set chAuto = false
        call ChaosUIUpdate()
        call ChaosSay(ChaosT("|cffcc99ffEvents auto OFF - manual only|r", "|cffcc99ffEvents auto VYP - jen ručně|r"))
    elseif b == chBtnFire then
        call ChaosFireRandom()
    endif
    set b = null
endfunction

function ChaosSchedTick takes nothing returns nothing
    if not chAuto then
        set chSchedN = 0
        return
    endif
    if chBusy then
        return
    endif
    set chSchedN = chSchedN + 1
    if chAutoCount == 0 then
        if chSchedN >= 1 then
            set chSchedN = 0
            call ChaosAutoEvent()
        endif
        return
    endif
    if chSchedN * 30 >= ChaosLevelSecs() then
        set chSchedN = 0
        call ChaosAutoEvent()
    endif
endfunction

function ChaosShowDialog takes nothing returns nothing
    local integer i = 0
    loop
        exitwhen i > 23
        call DialogDisplay(Player(i), chDialog, true)
        set i = i + 1
    endloop
endfunction

function ChaosMakeButton takes framehandle parent, string label, real x, real y, integer id returns framehandle
    local framehandle b = BlzCreateFrame("ScriptDialogButton", parent, 0, id)
    call BlzFrameSetLevel(b, 100)
    call BlzFrameSetSize(b, 0.090, 0.026)
    call BlzFrameSetAbsPoint(b, FRAMEPOINT_LEFT, x, y)
    call BlzFrameSetText(b, label)
    return b
endfunction

//  (UI show/hide + relabel helpers are defined earlier, before the dispatch section)

function ChaosMayControl takes nothing returns boolean
    return (not chCreatorOnly) or (GetLocalPlayer() == chCreator)
endfunction

function ChaosReadOnly takes nothing returns nothing
    call DisplayTextToPlayer(GetLocalPlayer(), 0.0, 0.0, ChaosT("|cffcc99ffRead-only - only the host can control Melee Events (host: -events host to share).|r", "|cffcc99ffJen pro čtení - Melee Events smí ovládat jen hostitel (hostitel: -events host pro sdílení).|r"))
endfunction

function ChaosUIClick takes nothing returns nothing
    local framehandle f = BlzGetTriggerFrame()
    local player clicker = GetTriggerPlayer()
    local boolean mine = (clicker == GetLocalPlayer())
    local boolean can = (not chCreatorOnly) or (clicker == chCreator)
    local boolean viewOnly
    // View / local-info buttons change only the client that clicked, so the
    // panel really is per-player.
    set viewOnly = (f == chBtnOpen) or (f == chBtnClose) or (f == chBtnBack) or (f == chBtnRandom)
    set viewOnly = viewOnly or (f == chBtnLang) or (f == chBtnLog) or (f == chBtnStats) or (f == chBtnReveal)
    set viewOnly = viewOnly or (f == chBtnStorm) or (f == chBtnCaravan) or (f == chBtnAwaken) or (f == chBtnDragon)
    set viewOnly = viewOnly or (f == chBtnDiablo) or (f == chBtnAngels) or (f == chBtnGhosts) or (f == chBtnHerd)
    set viewOnly = viewOnly or (f == chBtnBlight) or (f == chBtnBrew) or (f == chBtnGoblin)
    if viewOnly then
        if not mine then
            set f = null
            return
        endif
    else
        // Commands are synchronized: EVERY client must agree on whether the
        // click counts, so test the *clicker*. Testing GetLocalPlayer() here
        // made the host run an event alone -> network desync.
        if not can then
            if mine then
                call ChaosReadOnly()
            endif
            set f = null
            return
        endif
    endif
    if f == chBtnOpen then
        set chMenu = 1
        call ChaosUIUpdate()
        call ChaosSyncUI()
    elseif f == chBtnClose then
        set chMenu = 0
        call ChaosSyncUI()
    elseif f == chBtnBack then
        set chMenu = 1
        call ChaosSyncUI()
    elseif f == chBtnRandom then
        call ChaosOpenMenu(0)
    elseif f == chBtnStop then
        call ChaosStopAll()
    elseif f == chBtnAuto then
        call ChaosAutoAdvance()
        call ChaosUIUpdate()
    elseif f == chBtnTriggers then
        set chCreatorOnly = not chCreatorOnly
        call ChaosUIUpdate()
        call ChaosSyncUI()
    elseif f == chBtnElim then
        set chOnElim = not chOnElim
        call ChaosUIUpdate()
    elseif f == chBtnLang then
        if chLang == 1 then
            set chLang = 0
        else
            set chLang = 1
        endif
        call ChaosRelabel()
    elseif f == chBtnStrength then
        if chMenuEvent > 0 then
            set chStr[chMenuEvent] = chStr[chMenuEvent] + 1
            if chStr[chMenuEvent] > 3 then
                set chStr[chMenuEvent] = 0
            endif
            call BlzFrameSetText(chBtnStrength, ChaosT("Strength: ", "Síla: ") + ChaosStrLabel(chStr[chMenuEvent]))
        endif
    elseif f == chBtnEnable then
        if chMenuEvent > 0 then
            set chEnabled[chMenuEvent] = not chEnabled[chMenuEvent]
            call BlzFrameSetText(chBtnEnable, "Auto/Random: " + ChaosOnOff(chEnabled[chMenuEvent]))
        endif
    elseif f == chBtnStart then
        if chMenuEvent == 0 then
            call ChaosFireRandom()
        else
            call ChaosFireEvent(chMenuEvent)
        endif
        set chMenu = 1
        call ChaosSyncUI()
    elseif f == chBtnStorm then
        call ChaosOpenMenu(2)
    elseif f == chBtnCaravan then
        call ChaosOpenMenu(3)
    elseif f == chBtnAwaken then
        call ChaosOpenMenu(5)
    elseif f == chBtnDragon then
        call ChaosOpenMenu(6)
    elseif f == chBtnDiablo then
        call ChaosOpenMenu(7)
    elseif f == chBtnAngels then
        call ChaosOpenMenu(8)
    elseif f == chBtnGhosts then
        call ChaosOpenMenu(9)
    elseif f == chBtnHerd then
        call ChaosOpenMenu(10)
    elseif f == chBtnBlight then
        call ChaosOpenMenu(12)
    elseif f == chBtnGoblin then
        call ChaosOpenMenu(13)
    elseif f == chBtnBrew then
        call ChaosOpenMenu(4)
    elseif f == chBtnLog then
        call ChaosLogAdvance()
        call ChaosUIUpdate()
        call ChaosSay(ChaosT("|cffcc99ffEvents log: ", "|cffcc99ffEvents log: ") + ChaosLogLabel() + ChaosT(" (type -events dump to write it to a file)", " (napiš -events dump pro zápis do souboru)"))
    elseif f == chBtnStats then
        call ChaosStats()
    elseif f == chBtnReveal then
        set chReveal = not chReveal
        call ChaosRevealSet(chReveal)
        call ChaosUIUpdate()
        call ChaosSay(ChaosT("|cffcc99ffMap reveal: ", "|cffcc99ffOdhalení mapy: ") + ChaosRevealLabel())
    elseif f == chBtnPower then
        if chMenuEvent > 0 then
            call ChaosPowerAdvance(chMenuEvent)
            call BlzFrameSetText(chBtnPower, ChaosPowerLabel(chMenuEvent))
        endif
    endif
    set f = null
endfunction

function ChaosClock takes integer s returns string
    local integer m
    local integer r
    if s < 0 then
        set s = 0
    endif
    set m = s / 60
    set r = s - m * 60
    if r < 10 then
        return I2S(m) + ":0" + I2S(r)
    endif
    return I2S(m) + ":" + I2S(r)
endfunction

function ChaosNextSecs takes nothing returns integer
    local integer target = ChaosLevelSecs()
    local integer fireTick
    local integer remain
    if not chAuto then
        return -1
    endif
    if chAutoCount == 0 then
        set fireTick = 1
    else
        set fireTick = (target + 29) / 30
    endif
    set remain = (fireTick - chSchedN - 1) * 30 + R2I(TimerGetRemaining(chSched))
    if remain < 0 then
        set remain = 0
    endif
    return remain
endfunction

function ChaosNextLabel takes nothing returns string
    local integer e
    if not chAuto then
        return ChaosT("|cffcc99ffEvents: manual|r", "|cffcc99ffUdálosti: ručně|r")
    endif
    if chBusy then
        if chLastEvent > 0 then
            return ChaosT("|cffffcc00Running: ", "|cffffcc00Probíhá: ") + ChaosEventName(chLastEvent) + "|r"
        endif
        return ChaosT("|cffffcc00An event is running...|r", "|cffffcc00Probíhá událost...|r")
    endif
    set e = ChaosPoolPeek(ChaosTierForCount(chAutoCount + 1))
    if e == 0 then
        return ChaosT("|cffcc99ffNext event: none|r", "|cffcc99ffDalší událost: žádná|r")
    endif
    return ChaosT("|cffcc99ffNext event: ", "|cffcc99ffDalší událost: ") + ChaosEventName(e) + ChaosT(" in ", " za ") + ChaosClock(ChaosNextSecs()) + "|r"
endfunction

function ChaosNextTick takes nothing returns nothing
    set chElapsed = chElapsed + 1
    // Watchdog: an event that dies mid-start can leave the director stuck
    // "busy" for its whole window. If nothing has happened for 4 rounds,
    // clear it and roll one ourselves.
    if chAuto then
        if chElapsed - chLastEv > 4 * ChaosLevelSecs() then
            call ChaosBusyEnd()
            set chSchedN = 0
            set chLastEv = chElapsed
            call ChaosSay(ChaosT("|cffcc99ff[events] watchdog: nothing has started for 4 rounds - rolling one.|r", "|cffcc99ff[events] hlídací pes: čtyři kola bez události - losuji další.|r"))
            call ChaosAutoEvent()
        endif
    endif
    if chLblNext == null then
        return
    endif
    call BlzFrameSetText(chLblNext, ChaosNextLabel())
endfunction

function ChaosUIBuild takes nothing returns nothing
    local framehandle parent = BlzGetOriginFrame(ORIGIN_FRAME_GAME_UI, 0)
    set chBtnOpen    = ChaosMakeButton(parent, ChaosT("Events", "Události"), 0.006, 0.548, 40)
    set chBtnGoblin  = ChaosMakeButton(parent, ChaosEventShort(13), 0.098, 0.548, 29)
    set chLblNext     = BlzCreateFrameByType("TEXT", "EventsNext", parent, "", 0)
    call BlzFrameSetLevel(chLblNext, 100)
    // no font call here on purpose: BlzFrameSetFont does nothing on TEXT frames.
    // The map ships war3mapSkin.txt, whose [CustomSkin] points every font class
    // at a Czech-capable face, so this label inherits that.
    call BlzFrameSetAbsPoint(chLblNext, FRAMEPOINT_LEFT, 0.006, 0.205)
    call BlzFrameSetSize(chLblNext, 0.420, 0.052)
    call BlzFrameSetScale(chLblNext, 1.35)
    call BlzFrameSetText(chLblNext, ChaosNextLabel())
    set chBtnStorm   = ChaosMakeButton(parent, ChaosEventShort(2), 0.098, 0.506, 2)
    set chBtnCaravan = ChaosMakeButton(parent, ChaosEventShort(3), 0.190, 0.506, 3)
    set chBtnAwaken  = ChaosMakeButton(parent, ChaosEventShort(5), 0.282, 0.506, 5)
    set chBtnDragon  = ChaosMakeButton(parent, ChaosEventShort(6), 0.006, 0.478, 6)
    set chBtnDiablo  = ChaosMakeButton(parent, ChaosEventShort(7), 0.098, 0.478, 7)
    set chBtnAngels  = ChaosMakeButton(parent, ChaosEventShort(8), 0.190, 0.478, 8)
    set chBtnGhosts  = ChaosMakeButton(parent, ChaosEventShort(9), 0.282, 0.478, 9)
    set chBtnHerd    = ChaosMakeButton(parent, ChaosEventShort(10), 0.006, 0.450, 10)
    set chBtnBlight  = ChaosMakeButton(parent, ChaosEventShort(12), 0.098, 0.450, 12)
    set chBtnRandom  = ChaosMakeButton(parent, ChaosT("Random", "Náhodně"), 0.190, 0.450, 13)
    set chBtnAuto    = ChaosMakeButton(parent, ChaosAutoLabel(), 0.282, 0.450, 14)
    set chBtnStop    = ChaosMakeButton(parent, ChaosT("Stop", "Stop"), 0.006, 0.422, 15)
    set chBtnTriggers = ChaosMakeButton(parent, ChaosTrigLabel(), 0.098, 0.422, 16)
    set chBtnElim    = ChaosMakeButton(parent, ChaosElimLabel(), 0.190, 0.422, 17)
    set chBtnClose   = ChaosMakeButton(parent, ChaosT("Close", "Zavřít"), 0.282, 0.422, 18)
    set chBtnLang    = ChaosMakeButton(parent, ChaosLangLabel(), 0.006, 0.394, 19)
    set chBtnBrew    = ChaosMakeButton(parent, ChaosEventShort(4), 0.098, 0.394, 4)
    set chBtnLog     = ChaosMakeButton(parent, ChaosLogLabel(), 0.190, 0.394, 26)
    set chBtnStats   = ChaosMakeButton(parent, ChaosT("Stats", "Statistiky"), 0.282, 0.394, 27)
    set chBtnReveal  = ChaosMakeButton(parent, ChaosRevealLabel(), 0.006, 0.506, 28)
    set chBtnPower   = ChaosMakeButton(parent, ChaosPowerLabel(1), 0.006, 0.366, 25)
    set chSubTitle    = ChaosMakeButton(parent, ChaosT("Event", "Událost"), 0.006, 0.506, 20)
    call BlzFrameSetEnable(chSubTitle, false)
    set chBtnStrength = ChaosMakeButton(parent, "Strength: 2", 0.006, 0.478, 21)
    set chBtnEnable   = ChaosMakeButton(parent, "Auto/Random: ON", 0.006, 0.450, 22)
    set chBtnStart    = ChaosMakeButton(parent, "Start now", 0.006, 0.422, 23)
    set chBtnBack     = ChaosMakeButton(parent, "Back", 0.006, 0.394, 24)
    call ChaosShowSub(false)
    set chTrigUI = CreateTrigger()
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnOpen, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnStorm, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnCaravan, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnAwaken, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnDragon, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnDiablo, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnAngels, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnGhosts, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnHerd, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnBlight, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnStrength, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnEnable, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnStart, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnBack, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnRandom, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnAuto, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnStop, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnTriggers, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnElim, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnLang, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnBrew, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnGoblin, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnPower, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnLog, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnStats, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnReveal, FRAMEEVENT_CONTROL_CLICK)
    call BlzTriggerRegisterFrameEvent(chTrigUI, chBtnClose, FRAMEEVENT_CONTROL_CLICK)
    call TriggerAddAction(chTrigUI, function ChaosUIClick)
    call ChaosUIUpdate()
    call ChaosSyncUI()
endfunction

function ChaosElimFire takes nothing returns nothing
    call ChaosSay(ChaosT("|cffff4444A power has fallen, and the land answers.|r", "|cffff4444Jedna moc padla a země odpovídá.|r"))
    call ChaosAutoEvent()
endfunction

function ChaosElimPlayer takes nothing returns nothing
    if chOnElim then
        call TimerStart(chT3, 3.0, false, function ChaosElimFire)
    endif
endfunction

function ChaosFindCreator takes nothing returns player
    local integer i = 0
    loop
        exitwhen i > 23
        if GetPlayerController(Player(i)) == MAP_CONTROL_USER then
            if ChaosIsPlaying(i) then
                return Player(i)
            endif
        endif
        set i = i + 1
    endloop
    set i = 0
    loop
        exitwhen i > 15
        if IsPlayerObserver(Player(i)) then
            return Player(i)
        endif
        set i = i + 1
    endloop
    return Player(0)
endfunction

function ChaosInit takes nothing returns nothing
    local integer i = 0
    set chT1 = CreateTimer()
    set chT2 = CreateTimer()
    set chT3 = CreateTimer()
    set chT4 = CreateTimer()
    set chT5 = CreateTimer()
    set chT6 = CreateTimer()
    set chT7 = CreateTimer()
    set chT8 = CreateTimer()
    set chT9 = CreateTimer()
    set chT10 = CreateTimer()
    set chT11 = CreateTimer()
    set chT12 = CreateTimer()
    set chT13 = CreateTimer()
    set chT14 = CreateTimer()
    set chT15 = CreateTimer()
    set chT16 = CreateTimer()
    set chT17 = CreateTimer()
    set chT18 = CreateTimer()
    set chT19 = CreateTimer()
    set chSched = CreateTimer()
    set chBlAll = CreateGroup()
    set chBlStruct = CreateGroup()
    set chBeastG = CreateGroup()
    set chRevealR = Rect(GetCameraBoundMinX() - 2000.0, GetCameraBoundMinY() - 2000.0, GetCameraBoundMaxX() + 2000.0, GetCameraBoundMaxY() + 2000.0)
    set chFired = 0
    set chEsc = 1
    call TimerStart(chT9, 0.0, false, function ChaosCampScan)
    call TimerStart(chT13, 60.0, true, function ChaosCampGive)
    set chTrigDmg = CreateTrigger()
    call TriggerAddAction(chTrigDmg, function ChaosUnitDamaged)
    set chTrigDeath = CreateTrigger()
    call TriggerAddAction(chTrigDeath, function ChaosUnitDied)
    set chTrigPick = CreateTrigger()
    call TriggerRegisterAnyUnitEventBJ(chTrigPick, EVENT_PLAYER_UNIT_PICKUP_ITEM)
    call TriggerAddAction(chTrigPick, function ChaosItemPicked)
    set chTrigSpell = CreateTrigger()
    call TriggerRegisterAnyUnitEventBJ(chTrigSpell, EVENT_PLAYER_UNIT_SPELL_CAST)
    call TriggerAddAction(chTrigSpell, function ChaosUnitTargeted)
    set chTrigCmd = CreateTrigger()
    set i = 1
    loop
        exitwhen i > 13
        set chStr[i] = 0
        set chPow[i] = ChaosDefaultPower(i)
        set chEnabled[i] = true
        set i = i + 1
    endloop
    set chEnabled[11] = false
    set chEnabled[1] = false
    set chEnabled[5] = false
    set i = 0
    loop
        exitwhen i > 23
        call TriggerRegisterPlayerChatEvent(chTrigCmd, Player(i), "-events", false)
        call TriggerRegisterPlayerChatEvent(chTrigCmd, Player(i), "-chaos", false)
        set i = i + 1
    endloop
    call TriggerAddAction(chTrigCmd, function ChaosCommand)
    set chTrigKey = CreateTrigger()
    set i = 0
    loop
        exitwhen i > 23
        call BlzTriggerRegisterPlayerKeyEvent(chTrigKey, Player(i), OSKEY_F6, 0, false)
        set i = i + 1
    endloop
    call TriggerAddAction(chTrigKey, function ChaosKey)
    set chTrigElim = CreateTrigger()
    set i = 0
    loop
        exitwhen i > 23
        call TriggerRegisterPlayerEvent(chTrigElim, Player(i), EVENT_PLAYER_DEFEAT)
        set i = i + 1
    endloop
    call TriggerAddAction(chTrigElim, function ChaosElimPlayer)
    set chTrigSummon = CreateTrigger()
    call TriggerAddAction(chTrigSummon, function ChaosMeteorLanded)
    set chTrigEnd = CreateTrigger()
    set chTrigEnd2 = CreateTrigger()
    set i = 0
    loop
        exitwhen i > 23
        call TriggerRegisterPlayerEvent(chTrigEnd, Player(i), EVENT_PLAYER_VICTORY)
        call TriggerRegisterPlayerEvent(chTrigEnd2, Player(i), EVENT_PLAYER_DEFEAT)
        set i = i + 1
    endloop
    call TriggerAddAction(chTrigEnd, function ChaosEndDump)
    call TriggerAddAction(chTrigEnd2, function ChaosEndDumpLose)
    set chMenu = 0
    set chAutoState = 2
    set chAuto = true
    set chLevel = 2
    set chCreator = ChaosFindCreator()
    if IsPlayerObserver(chCreator) then
        set chReveal = true
        call ChaosRevealSet(true)
    endif
    call ChaosUIBuild()
    if chAuto then
        call ChaosAnnounceNext(30)
    endif
    call TimerStart(chSched, 30.0, true, function ChaosSchedTick)
    call TimerStart(chT16, 1.0, true, function ChaosNextTick)
    call TimerStart(chT19, 60.0, true, function ChaosDumpFile)
    if chCreatorOnly then
        call DisplayTextToPlayer(chCreator, 0.0, 0.0, ChaosT("|cffcc99ffMelee Events ready. You are the host - open the Events menu (button or F6), or type -events help.|r", "|cffcc99ffMelee Events připraven. Jsi hostitel - otevři menu Události (tlačítkem nebo F6), nebo napiš -events help.|r"))
        if GetLocalPlayer() != chCreator then
            call DisplayTextToPlayer(GetLocalPlayer(), 0.0, 0.0, ChaosT("|cffcc99ffPress F6 to view the Melee Events menu (read-only until the host shares control).|r", "|cffcc99ffStiskni F6 pro zobrazení menu Melee Events (jen pro čtení, dokud hostitel nesdílí ovládání).|r"))
        endif
    else
        call ChaosSay(ChaosT("|cffcc99ffMelee Events ready - open the Events menu (button or F6), or type -events help.|r", "|cffcc99ffMelee Events připraven - otevři menu Události (tlačítkem nebo F6), nebo napiš -events help.|r"))
    endif
endfunction
