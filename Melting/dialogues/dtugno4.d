EXTEND_BOTTOM WSMITH01 13

IF ~PartyHasItem("dtaltwea")~ THEN GOTO dtupgradeaw

END

APPEND WSMITH01

IF ~~ THEN BEGIN dtupgradeaw
SAY @1012
IF ~Global("dtForgeaw","GLOBAL",0)
    PartyGoldGT(4999)
    PartyHasItem("dtaltwea")
    NumItemsPartyGT("dtrenya",2)~
    THEN REPLY @1013
    DO ~SetGlobal("dtForgeaw","GLOBAL",1)
	SetGlobal("dtCromwellaw","GLOBAL",1)
    TakePartyGold(5000)
    DestroyGold(5000)~
    GOTO 56

IF ~~ THEN REPLY @1014 GOTO dtupgradeNoaw
END

IF ~~ THEN BEGIN dtupgradeNoaw
SAY @1015
COPY_TRANS WSMITH01 13
END

END