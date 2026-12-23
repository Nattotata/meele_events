globals
    timer                   chSched = null
    timer                   chT1 = null
    timer                   chT2 = null
    timer                   chT3 = null
    integer                 chWave = 0
    integer                 chCount = 0
    integer                 chSchedN = 0
    integer                 chLevel = 2
    boolean                 chAuto = false
    boolean                 chBusy = false
    boolean                 chAwake = false
    boolean                 chDragonOut = false
    unit array              chGate
    unit array              chWl
    unit                    chSeal = null
    unit                    chRoost = null
    weathereffect           chWeather = null
    trigger                 chTrigDmg = null
    trigger                 chTrigDeath = null
    trigger                 chTrigCmd = null
    trigger                 chTrigDlg = null
    dialog                  chDialog = null
    button                  chBtnOn = null
    button                  chBtnOff = null
    button                  chBtnFire = null
    real                    chPX = 0.0
    real                    chPY = 0.0
    framehandle             chBtnStorm = null
    framehandle             chBtnCaravan = null
    framehandle             chBtnMurloc = null
    framehandle             chBtnAwaken = null
    framehandle             chBtnDragon = null
    framehandle             chBtnRandom = null
    framehandle             chBtnAuto = null
    framehandle             chBtnStop = null
    trigger                 chTrigUI = null
    framehandle             chSubTitle = null
    framehandle             chBtnStrength = null
    framehandle             chBtnEnable = null
    framehandle             chBtnStart = null
    framehandle             chBtnBack = null
    integer                 chMenuEvent = 0
    integer array           chStr
    boolean array           chEnabled
    unit                    chBoss = null
    unit                    chCathedral = null
    unit array              chAngels
    integer                 chAngelsN = 0
    unit array              chDevils
    integer                 chDevilsN = 0
    integer                 chPhase = 0
    player                  chAngelP = null
    real                    chAngelX = 0.0
    real                    chAngelY = 0.0
    real                    chDevilX = 0.0
    real                    chDevilY = 0.0
    boolean                 chBattleOver = false
    timer                   chT4 = null
    framehandle             chBtnDiablo = null
    framehandle             chBtnAngels = null
    integer                 chGhostN = 0
    timer                   chT5 = null
    framehandle             chBtnGhosts = null
    boolean                 chGhostVis = false
    real array              chWkX
    real array              chWkY
    integer                 chWkN = 0
    integer                 chGhostPhase = 0
    item                    chEgg = null
    unit                    chDragon = null
    trigger                 chTrigPick = null
    boolean                 chStormPaid = false
    unit array              chHerd
    integer                 chHerdN = 0
    unit                    chHerdAlpha = null
    integer                 chBeastN = 0
    timer                   chT6 = null
    framehandle             chBtnHerd = null
    real                    chDestX = 0.0
    real                    chDestY = 0.0
    unit array              chStamp
    integer                 chStampN = 0
    unit                    chStampBull = null
    integer                 chStampT = 0
    timer                   chT7 = null
    framehandle             chBtnStamp = null
    real                    chStampDestY = 0.0
    integer                 chStampDir = 1
    integer array           chCell
    integer                 chAutoState = 0
    boolean                 chCreatorOnly = true
    player                  chCreator = null
    integer                 chMenu = 0
    framehandle             chBtnOpen = null
    framehandle             chBtnClose = null
    framehandle             chBtnTriggers = null
    boolean                 chOnElim = true
    framehandle             chBtnElim = null
    trigger                 chTrigElim = null
    integer                 chLang = 1
    framehandle             chBtnLang = null
    timer                   chT8 = null
    integer                 chBlPhase = 0
    integer                 chBlTick = 0
    integer                 chBlCycle = 0
    weathereffect           chBlWeather = null
    real array              chSX
    real array              chSY
    group                   chBlAll = null
    group                   chBlStruct = null
    framehandle             chBtnBlight = null
    integer                 chFired = 0
    integer                 chEsc = 1
    unit                    chBeast = null
    group                   chBeastG = null
    unit array              chRoam
    integer                 chAutoCount = 0
    lightning array         chBolt
    unit array              chCamps
    integer array           chCampK
    real array              chCampX
    real array              chCampY
    item array              chKeg
    integer array           chKegT
    integer array           chCampPool
    integer                 chFacA = 0
    integer                 chFacB = 0
    integer                 chLog = 1
    integer                 chStatUnits = 0
    string array            chLogLine
    integer                 chLogN = 0
    framehandle             chBtnLog = null
    framehandle             chBtnStats = null
    framehandle             chBtnReveal = null
    boolean                 chReveal = false
    fogmodifier             chFogAll = null
    rect                    chRevealR = null
    trigger                 chTrigKey = null
    integer                 chCampN = 0
    real array              chMineX
    real array              chMineY
    unit array              chMineUnit
    integer array           chMineMax
    integer array           chMineSnap
    integer                 chMineN = 0
    real                    chSpotX = 0.0
    real                    chSpotY = 0.0
    framehandle             chBtnBrew = null
    timer                   chT9 = null
    unit array              chPeace
    integer array           chPeaceCamp
    integer                 chCampSeq = 0
    integer                 chCampT = 0
    integer                 chBeastLeft = 0
    integer                 chBeastGen = 0
    timer                   chT14 = null
    timer                   chT15 = null
    timer                   chT13 = null
    timer                   chT10 = null
    timer                   chT11 = null
    integer array           chPool
    integer                 chPoolN = 0
    real                    chOffX = 0.0
    real                    chOffY = 0.0
    integer                 chStormWild = 0
    integer                 chWlN = 0
    timer                   chT12 = null
    boolean                 chNightOn = false
    real                    chNightTime = 0.0
    trigger                 chTrigSpell = null
    integer array           chPow
    framehandle             chBtnPower = null
    framehandle             chBtnGoblin = null
    framehandle             chLblNext = null
    integer                 chGhostJoke = 0
    timer                   chT16 = null
    integer                 chLastEvent = 0
    integer                 chElapsed = 0
    integer                 chLastEv = 0
    unit array              chCaravan
    integer                 chCaravanN = 0
    unit array              chMule
    integer                 chMuleN = 0
    integer                 chCaravanCid = 0
    real                    chGobX = 0.0
    real                    chGobY = 0.0
    real                    chGobBX = 0.0
    real                    chGobBY = 0.0
    timer                   chT18 = null
    timer                   chT19 = null
    trigger                 chTrigEnd = null
    trigger                 chTrigEnd2 = null
    trigger                 chTrigSummon = null
    boolean array           chRoamTaken
    unit                    chHeroA = null
    unit                    chHeroB = null
    string                  chHeroNameA = ""
    string                  chHeroNameB = ""
    real array              chPlacedX
    real array              chPlacedY
    integer                 chPlacedN = 0
    integer                 chPingN = 0
    unit array              chPingU
    real array              chPingX
    real array              chPingY
    integer array           chPingR
    integer array           chPingG
    integer array           chPingB
    timer                   chT17 = null
    real                    chCaravanSX = 0.0
    real                    chCaravanSY = 0.0
    real                    chCaravanTX = 0.0
    real                    chCaravanTY = 0.0
endglobals
