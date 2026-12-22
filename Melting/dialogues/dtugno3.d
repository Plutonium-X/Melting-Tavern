EXTEND_BOTTOM WSMITH01 13

IF ~PartyHasItem("dtchuiz")~ THEN GOTO dtupgradecz

END

APPEND WSMITH01

IF ~~ THEN BEGIN dtupgradecz
SAY @1008
IF ~Global("dtForgecz","GLOBAL",0)
    PartyGoldGT(4999)
    PartyHasItem("dtchuiz")
    NumItemsPartyGT("dtrenya",2)~
    THEN REPLY @1009
    DO ~SetGlobal("dtForgecz","GLOBAL",1)
	SetGlobal("dtCromwellcz","GLOBAL",1)
    TakePartyGold(5000)
    DestroyGold(5000)~
    GOTO 56

IF ~~ THEN REPLY @1010 GOTO dtupgradeNocz
END

IF ~~ THEN BEGIN dtupgradeNocz
SAY @1011
COPY_TRANS WSMITH01 13
END

END