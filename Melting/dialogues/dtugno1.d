EXTEND_BOTTOM WSMITH01 13

IF ~PartyHasItem("dtwanda")~ THEN GOTO dtupgradewd

END

APPEND WSMITH01

IF ~~ THEN BEGIN dtupgradewd
SAY @1000
IF ~Global("dtForgewd","GLOBAL",0)
    PartyGoldGT(6999)
    PartyHasItem("dtwanda")
    NumItemsPartyGT("dtrenya",2)~
    THEN REPLY @1001
    DO ~SetGlobal("dtForgewd","GLOBAL",1)
	SetGlobal("dtCromwellwd","GLOBAL",1)
    TakePartyGold(7000)
    DestroyGold(7000)~
    GOTO 56

IF ~~ THEN REPLY @1002 GOTO dtupgradeNowd
END

IF ~~ THEN BEGIN dtupgradeNowd
SAY @1003
COPY_TRANS WSMITH01 13
END

END