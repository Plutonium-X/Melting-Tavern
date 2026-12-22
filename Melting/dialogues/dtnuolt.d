BEGIN DTNUOLT

CHAIN IF~Global("dtnuolt","GLOBAL",0)~THEN DTNUOLT AR0
	@0
	END
	IF ~~ THEN REPLY @1 GOTO AR1
	IF ~~ THEN REPLY @2 GOTO AR2
	IF ~~ THEN REPLY @9 GOTO AR3
	IF ~~ THEN REPLY @3 GOTO AR4
	IF ~Global("dtxunrw","GLOBAL",1)~ THEN REPLY @21 GOTO AR5
	IF ~PartyHasItem("dtcaili")~ THEN REPLY @79 GOTO AR10	
	IF ~Global("dtxunsh","GLOBAL",5)~ THEN REPLY @93 GOTO AR13
	IF ~Global("dtxunsh","GLOBAL",10)~ THEN REPLY @98 GOTO AR14
	IF ~Global("dtdunpaiquest","GLOBAL",1) PartyHasItem("dtdunup") PartyHasItem("dtdundn")~ THEN REPLY @104 GOTO AR15
	IF ~GlobalGT("dtdunpaiquest","GLOBAL",1)~ THEN REPLY @117 GOTO AR18
	IF ~PartyHasItem("dtjiaos") PartyHasItem("dtdunup") PartyHasItem("dtdundn")~ THEN REPLY @139 GOTO AR19	
	IF ~PartyHasItem("dtlanyu")~ THEN REPLY @196 GOTO MY1


CHAIN DTNUOLT AR15		
	@105	
	=@106
	=@107
	END
	IF ~~ THEN REPLY @108 GOTO AR16
	IF ~~ THEN REPLY @109 GOTO AR16 
	
CHAIN DTNUOLT AR16		
	@110
	=@111
	=@112
	END
	IF ~~ THEN REPLY @113 GOTO AR17 
	
CHAIN DTNUOLT AR17
	@114	
	=@115
	=@116
	END
	IF ~~ THEN 		
	DO ~SetGlobal("dtdunpaiquest","GLOBAL",2)
		AddJournalEntry(@10032,QUEST)~
EXIT
	
CHAIN DTNUOLT AR18
	@118	
	== DTNUOLT @119
	== DTNUOLT @120
	== DTXUNSH @121		
	== DTNUOLT @122		
	END
	IF ~~ THEN 
EXIT	

CHAIN DTNUOLT AR19		
	@140	
	=@141
	=@142	
	END
	IF ~~ THEN REPLY @143 GOTO AR20 
	IF ~~ THEN REPLY @144 GOTO AR20 
	
CHAIN DTNUOLT AR20
	@145
	=@146
	END
	IF ~~ THEN REPLY @147 GOTO AR21  		

CHAIN DTNUOLT AR21		
	@148	
	=@149	
	=@150	
	END
	IF ~~ THEN 
	DO ~TakePartyItemNum("dtjiaos",1)
		TakePartyItemNum("dtdundn",1)
		TakePartyItemNum("dtdunup",1)
		DestroyItem("dtjiaos")		
		DestroyItem("dtdunup")		
		DestroyItem("dtdundn")		
		GiveItemCreate("dtdunpa",Player1,1,0,0)
		SetGlobal("dtdunpaiquest","GLOBAL",4)	
		AddJournalEntry(@10034,QUEST)~
EXIT
		
		
CHAIN DTNUOLT AR1
	@4
	== DTXUNSH @5
	== DTNUOLT @6
	== DTXUNSH @7
	== DTNUOLT @8
	END
	IF ~~ THEN 
EXIT	
	
CHAIN DTNUOLT AR2
	@10
	== DTNUOLT @11
	== DTXUNSH @12
	== DTNUOLT @13
	== DTXUNSH @14
	END
	IF ~~ THEN 
EXIT	
	
CHAIN DTNUOLT AR3	
	@15
	== DTNUOLT @16
	== DTXUNSH @17
	== DTNUOLT @18
	== DTXUNSH @19
	END
	IF ~~ THEN 
EXIT	

CHAIN DTNUOLT AR4	
	@20
	END
	IF ~~ THEN 
	DO ~StartStore("dtlvdin",LastTalkedToBy())~
EXIT
	
CHAIN DTNUOLT AR5
	@22
	END
	IF ~~ THEN REPLY @23 GOTO AR6 	
	
CHAIN DTNUOLT AR6
	@24
	== DTXUNSH @25
	== DTNUOLT @26
	== DTNUOLT @27
	== DTXUNSH @28		
	== DTNUOLT @29
	END
	IF ~~ THEN REPLY @30 EXTERN DTXUNSH AR7 	
	IF ~~ THEN REPLY @31 EXTERN DTXUNSH AR7	
	
CHAIN DTXUNSH AR7	
	@32
	== DTXUNSH @33
	== DTNUOLT @34
	END
	IF ~~ THEN REPLY @35 EXTERN DTNUOLT AR8		
	IF ~~ THEN REPLY @36 EXTERN DTNUOLT AR9		

CHAIN DTNUOLT AR9
	@37
	END
	IF ~~ THEN 
EXIT	

CHAIN DTNUOLT AR8	
	@38
	== DTNUOLT @39
	== DTXUNSH @40	
	END
	IF ~~ THEN
	DO ~SetGlobal("dtxunrw","GLOBAL",2)
		AddJournalEntry(@10014,QUEST)~
EXIT

CHAIN DTNUOLT AR10
	@80
	END
	IF ~~ THEN REPLY @81 GOTO AR11	

CHAIN DTNUOLT AR11
	@82
	== DTNUOLT @83
	== DTXUNSH @84	
	== DTNUOLT @85
	== DTNUOLT @86
	== DTXUNSH @87
	== DTNUOLT @88
	END
	IF ~~ THEN REPLY @89 GOTO AR12	
	IF ~~ THEN REPLY @90 GOTO AR12	

CHAIN DTNUOLT AR12
	@91
	=@92
	END
	IF ~~ THEN 
	DO ~SetGlobal("dtxunrw","GLOBAL",3)
		SetGlobalTimer("dtjianshe","GLOBAL",TWO_DAYS)
		AddExperienceParty(4000)
		TakePartyItemNum("dtcaili",1)
		DestroyItem("dtcaili")
		GiveItemCreate("dtwydpg",Player1,1,0,0)
		GiveGoldForce(500)
		EraseJournalEntry(@10000)
		EraseJournalEntry(@10014)
		EraseJournalEntry(@10015)
		AddJournalEntry(@10016,QUEST_DONE)~
EXIT

CHAIN DTNUOLT AR13
	@94
	== DTNUOLT @95
	== DTXUNSH @96
	== DTNUOLT @97
	END
	IF ~~ THEN 
EXIT	

CHAIN DTNUOLT AR14
	@99
	== DTNUOLT @100
	== DTXUNSH @101
	== DTNUOLT @102
	== DTNUOLT @103
	END
	IF ~~ THEN 
EXIT	


BEGIN DTPANGN

CHAIN IF~Global("dtpangn","GLOBAL",0) !See(Player1)~THEN DTPANGN PN5
	@41
	END
	IF ~~ THEN 
EXIT	
	
CHAIN IF~Global("dtpangn","GLOBAL",0) See(Player1)~THEN DTPANGN PN0
	@41
	END
	IF ~~ THEN REPLY @42 GOTO PN1	
	IF ~~ THEN REPLY @43 GOTO PN2

CHAIN DTPANGN PN2
	@44
	=@45
	END
	IF ~~ THEN 
EXIT	

CHAIN DTPANGN PN1	
	@46
	END
	IF ~~ THEN REPLY @47 GOTO PN3		

CHAIN DTPANGN PN3
	@48
	=@49
	END
	IF ~~ THEN REPLY @50 GOTO PN4		
	IF ~~ THEN REPLY @51 GOTO PN4		

CHAIN DTPANGN PN4		
	@52
	=@53
	END
	IF ~~ THEN 
	DO ~SetGlobal("dtpangn","GLOBAL",1)
		CreateCreature("dtdasho",[645.392],6)~
EXIT
	
CHAIN IF~Global("dtpangn","GLOBAL",4) See(Player1)~THEN DTPANGN PN6
	@73
	=@74
	=@75
	END
	IF ~~ THEN 	
	DO ~SetGlobal("dtpangn","GLOBAL",5)	
		SetGlobal("dtwuqialt","GLOBAL",1)	
		GiveItemCreate("dtcaili",Player1,1,0,0)
		AddJournalEntry(@10015,QUEST)~
EXIT

CHAIN IF~Global("dtpangn","GLOBAL",5)~THEN DTPANGN PN7	
	@75
	END
	IF ~~ THEN REPLY @123 GOTO PN7.1
	IF ~Global("dtdunpaiquest","GLOBAL",2)~ THEN REPLY @125 GOTO PN9	 	

CHAIN DTPANGN PN7.1			
	@124
	END
	IF ~~ THEN 
EXIT	
	
CHAIN IF~Global("dtpangn","GLOBAL",6)~THEN DTPANGN PN8	
	@76
	=@77
	=@78
	END
	IF ~~ THEN 	
	DO ~SetGlobal("dtpangn","GLOBAL",5)	
		GiveItemCreate("dtcaili",Player1,1,0,0)
		AddJournalEntry(@10015,QUEST)~
EXIT
	
CHAIN DTPANGN PN9	
	@126
	=@127
	END
	IF ~!Global("dtwuqialt","GLOBAL",1)~ THEN REPLY @128 GOTO PN10		
	IF ~Global("dtwuqialt","GLOBAL",1)~ THEN REPLY @128 GOTO AW01		
	IF ~~ THEN REPLY @129 GOTO PN11		
	
CHAIN DTPANGN AW01
	@246
	=@247
	=@248
	END
	IF ~~ THEN REPLY @249 GOTO AW02
	IF ~~ THEN REPLY @250 GOTO AW02

CHAIN DTPANGN AW02
	@251	
	=@252
	END
	IF ~~ THEN 
	DO ~SetGlobal("dtpangn","GLOBAL",9)
		SetGlobal("dtdunpaiquest","GLOBAL",3)
		SetGlobal("dtwuqialt","GLOBAL",2)
		GiveItemCreate("dtjiaos",Player1,1,0,0)
		GiveItemCreate("dtaltwea",Player1,1,0,0)
		AddJournalEntry(@10033,QUEST)~
EXIT	

CHAIN DTPANGN PN11			
	@130	
	=@131 
	=@132	
	END
	IF ~~ THEN 	
	DO ~ReputationInc(-1)
		SetGlobal("dtpangn","GLOBAL",8)
		SetGlobal("dtdunpaiquest","GLOBAL",3)
		GiveItemCreate("dtjiaos",Player1,1,0,0)
		AddJournalEntry(@10033,QUEST)~
EXIT

CHAIN DTPANGN PN10
	@133
	=@134
	END
	IF ~PartyGoldGT(499)~ THEN REPLY @136 GOTO PN12		
	IF ~~ THEN REPLY @135 GOTO PN11		

CHAIN DTPANGN PN12		
	@137
	=@138
	END
	IF ~~ THEN 	
	DO ~SetGlobal("dtpangn","GLOBAL",9)
		SetGlobal("dtdunpaiquest","GLOBAL",3)
		GiveItemCreate("dtjiaos",Player1,1,0,0)
		TakePartyGold(500)
		AddJournalEntry(@10033,QUEST)~
EXIT	

CHAIN IF~Global("dtpangn","GLOBAL",9)~THEN DTPANGN PN13		
	@138
	END
	IF ~~ THEN 	
EXIT	

CHAIN IF~Global("dtpangn","GLOBAL",8)~THEN DTPANGN PN14		
	@132
	END
	IF ~~ THEN 	
EXIT		
	
	
BEGIN DTDASHO

CHAIN IF~Global("dtpangn","GLOBAL",2)~THEN DTDASHO DS0
	@54
	== DTDASHO @55
	== DTPANGN @56
	== DTDASHO @57	
	== DTDASHO @58	
	== DTPANGN @59		
	== DTDASHO @60	
	END
	IF ~~ THEN REPLY @61 GOTO DS1 	

CHAIN DTDASHO DS1
	@62
	=@63
	END
	IF ~~ THEN REPLY @64 GOTO DS2 	
	IF ~~ THEN REPLY @65 GOTO DS3 	

CHAIN DTDASHO DS2	
	@66
	END	
	IF ~PartyGoldGT(4999)~ THEN REPLY @67 GOTO DS4 	
	IF ~~ THEN REPLY @68 GOTO DS3	
	
CHAIN DTDASHO DS3	
	@69
	END	
	IF ~~ THEN 		
	DO ~SetGlobal("dtpangn","GLOBAL",3)
		ChangeEnemyAlly("DTDASHO",ENEMY)~
EXIT
	
CHAIN DTDASHO DS4
	@70
	== DTPANGN @71
	== DTDASHO @72
	END	
	IF ~~ THEN	
	DO ~TakePartyGold(5000)	
		SetGlobal("dtpangn","GLOBAL",4)
		ActionOverride("DTDASHO",EscapeArea())~
EXIT
	
	
BEGIN DTDUNPA

CHAIN IF~Global("dtdunpaiquest","GLOBAL",4)~THEN DTDUNPA DP0	
	@151
	=@152
	=@153
	END	
	IF ~~ THEN REPLY @154 GOTO DP1	
	IF ~~ THEN REPLY @155 GOTO DP2	

CHAIN DTDUNPA DP2
	@156
	END	
	IF ~~ THEN 
EXIT	

CHAIN DTDUNPA DP1	
	@157
	=@158
	=@160
	END	
	IF ~~ THEN
	DO ~SetGlobal("dtdunpaiquest","GLOBAL",5)
		ReallyForceSpellRES("dthuoxy",Myself)~
EXIT	

CHAIN IF~!Global("dtdunpaiquest","GLOBAL",4)~THEN DTDUNPA DP3	
	@159	
	END	
	IF ~~ THEN
EXIT	
	
	
BEGIN DTYUFAN

CHAIN IF~GlobalLT("dtyufan","GLOBAL",4)~THEN DTYUFAN YF0
	@161
	END	
	IF ~Global("dtyufan","GLOBAL",0)~ THEN REPLY @162 GOTO YF1
	IF ~~ THEN REPLY @163 GOTO YF2
	IF ~~ THEN REPLY @164 GOTO YF3
	IF ~Global("dtyufan","GLOBAL",2) PartyGoldGT(9)~ THEN REPLY @208 GOTO YF4
	IF ~GlobalGT("dtyufan","GLOBAL",2)~ THEN REPLY @221 GOTO YF8
	IF ~NumItemsPartyGT("dtchrou",2)~ THEN REPLY @224 GOTO YF9
	
CHAIN IF~Global("dtyufan","GLOBAL",5)~THEN DTYUFAN YF10
	@228
	=@229
	=@230
	END	
	IF ~~ THEN 
	DO ~CreateCreature("dtnuolt",[1055.2725],6)
		SetGlobal("dtyufan","GLOBAL",6)~
EXIT

CHAIN IF~Global("dtyufan","GLOBAL",7)~THEN DTYUFAN YF11
	@231
	== DTNUOLT @232
	== DTNUOLT @233
	== DTYUFAN @234
	== DTNUOLT @235
	== DTNUOLT @236
	== DTYUFAN @237
	== DTNUOLT @238
	END	
	IF ~~ THEN 
	DO ~SetGlobal("dtyufan","GLOBAL",8)
		ActionOverride("dtnuolt",EscapeArea())
		EraseJournalEntry(@10040)		
		EraseJournalEntry(@10041)		
		EraseJournalEntry(@10042)		
		EraseJournalEntry(@10043)
		AddJournalEntry(@10044,QUEST_DONE)~
EXIT

CHAIN IF~GlobalGT("dtyufan","GLOBAL",7)~THEN DTYUFAN YF12
	@239
	END
	IF ~Global("dtyufan","GLOBAL",8)~ THEN REPLY @240 GOTO YF13
	IF ~GlobalGT("dtyufan","GLOBAL",7)~ THEN REPLY @243 GOTO YF14	
	IF ~~ THEN REPLY @163 GOTO YF2
	IF ~~ THEN REPLY @164 GOTO YF3
	IF ~GlobalGT("dtyufan","GLOBAL",2)~ THEN REPLY @221 GOTO YF8

CHAIN DTYUFAN YF13
	@241
	=@242
	END	
	IF ~~ THEN 
	DO ~SetGlobal("dtyufan","GLOBAL",9)
		GiveItemCreate("dtwangy",Player1,1,0,0)~
EXIT

CHAIN DTYUFAN YF14
	@244
	=@245
	END	
	IF ~~ THEN
EXIT


CHAIN DTYUFAN YF3
	@165
	=@166
	END	
	IF ~~ THEN 
EXIT

CHAIN DTYUFAN YF2
	@167
	=@168
	=@169
	END	
	IF ~~ THEN 
EXIT	

CHAIN DTYUFAN YF1
	@170
	=@171
	=@172
	END	
	IF ~~ THEN REPLY @173 GOTO YF1.1
	IF ~~ THEN REPLY @174 GOTO YF1.2

CHAIN DTYUFAN YF1.2
	@175
	END	
	IF ~~ THEN 
EXIT

CHAIN DTYUFAN YF1.1
	@176
	=@177
	END	
	IF ~~ THEN REPLY @178 GOTO YF1.12 

CHAIN DTYUFAN YF1.12
	@179
	=@180
	=@181
	END	
	IF ~~ THEN REPLY @182 GOTO YF1.13 
	IF ~~ THEN REPLY @183 GOTO YF1.14 

CHAIN DTYUFAN YF1.14
	@185
	END	
	IF ~~ THEN 
EXIT

CHAIN DTYUFAN YF1.13
	@186
	=@187
	END	
	IF ~~ THEN 
	DO ~SetGlobal("dtyufan","GLOBAL",1)
		AddJournalEntry(@10040,QUEST)
		GiveItemCreate("dtlanyu",Player1,1,0,0)~
EXIT		


CHAIN DTYUFAN YF4
	@209
	END	
	IF ~~ THEN REPLY @210 GOTO YF5

CHAIN DTYUFAN YF5
	@211
	=@212
	END	
	IF ~~ THEN REPLY @214 GOTO YF6
	IF ~~ THEN REPLY @215 GOTO YF6

CHAIN DTYUFAN YF6
	@216
	=@217
	END	
	IF ~~ THEN REPLY @218 GOTO YF7

CHAIN DTYUFAN YF7
	@219
	=@220
	=@213
	END	
	IF ~~ THEN 
	DO ~SetGlobal("dtyufan","GLOBAL",3)
		TakePartyGold(10)
		DestroyGold(10)
		AddJournalEntry(@10042,QUEST)~
EXIT

CHAIN DTYUFAN YF8
	@222
	=@223
	END	
	IF ~~ THEN
EXIT

CHAIN DTYUFAN YF9
	@225
	=@226
	=@227
	END	
	IF ~~ THEN
	DO ~SetGlobal("dtyufan","GLOBAL",4)
		SetGlobalTimer("dtyufanhi","GLOBAL",ONE_DAY)	
		TakePartyItemNum("dtchrou",3)	
		DestroyItem("dtchrou") 	
		DestroyItem("dtchrou") 	
		DestroyItem("dtchrou") 
		AddJournalEntry(@10043,QUEST)
		EscapeArea()~
EXIT		
	
	
ADD_TRANS_TRIGGER TRINNK01 0 ~False()~

EXTEND_BOTTOM TRINNK01 0
IF ~PartyHasItem("dtlanyu")~ THEN REPLY @188 GOTO LY0
END

EXTEND_BOTTOM TRINNK01 1
IF ~PartyHasItem("dtlanyu")~ THEN REPLY @188 GOTO LY0
END

EXTEND_BOTTOM TRINNK01 14
IF ~PartyHasItem("dtlanyu")~ THEN REPLY @188 GOTO LY0
END

CHAIN TRINNK01 LY0
	@189
	END
	IF ~~ THEN REPLY @190 GOTO LY1

CHAIN TRINNK01 LY1
	@191	
	=@192
	=@193
	END
	IF ~~ THEN REPLY @194 GOTO LY2 	

CHAIN TRINNK01 LY2	
	@195	
	END
	IF ~~ THEN 
EXIT	
	
	
CHAIN DTNUOLT MY1	
	@197
	=@198
	END
	IF ~~ THEN REPLY @199 GOTO MY2

CHAIN DTNUOLT MY2
	@200
	=@201
	END
	IF ~~ THEN REPLY @202 GOTO MY3

CHAIN DTNUOLT MY3
	@203
	=@204
	=@205
	END
	IF ~~ THEN REPLY @206 GOTO MY4

CHAIN DTNUOLT MY4
	@207
	END
	IF ~~ THEN 
	DO ~SetGlobal("dtyufan","GLOBAL",2)
		TakePartyItemNum("dtlanyu",1)
		DestroyItem("dtlanyu")	
		GiveGoldForce(10)
		AddJournalEntry(@10041,QUEST)~
EXIT
