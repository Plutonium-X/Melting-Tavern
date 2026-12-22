EXTEND_BOTTOM WSMITH01 13

IF ~PartyHasItem("dtchmao")~ THEN GOTO dtupgradecm

END

APPEND WSMITH01

IF ~~ THEN BEGIN dtupgradecm
SAY @1004
IF ~Global("dtForgecm","GLOBAL",0)
    PartyGoldGT(5999)
    PartyHasItem("dtchmao")
    NumItemsPartyGT("dtrenya",2)~
    THEN REPLY @1005
    DO ~SetGlobal("dtForgecm","GLOBAL",1)
	SetGlobal("dtCromwellcm","GLOBAL",1)
    TakePartyGold(6000)
    DestroyGold(6000)~
    GOTO 56

IF ~~ THEN REPLY @1006 GOTO dtupgradeNocm
END

IF ~~ THEN BEGIN dtupgradeNocm
SAY @1007
COPY_TRANS WSMITH01 13
END

END