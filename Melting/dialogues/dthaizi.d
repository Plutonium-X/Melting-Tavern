BEGIN DTHAIZI

CHAIN IF~Global("dthaizi","GLOBAL",1)~THEN DTHAIZI HZ0
	@0
	END
	IF ~~ THEN REPLY @1 GOTO HZ1
	IF ~~ THEN REPLY @2 GOTO HZ1
	IF ~~ THEN REPLY @3 GOTO HZ1

CHAIN DTHAIZI HZ1
	@4
	END
	IF ~~ THEN 
	DO ~SetGlobal("dthaizi","GLOBAL",2)
		CreateCreature("ELEMEP05",[464.453],7)
		CreateCreature("ELEMEP05",[384.373],7)
		CreateCreature("ELEMEP05",[464.373],7)
		CreateCreature("ELEMEP05",[384.453],7)
		CreateVisualEffectObject("SPUNHOLY","dthaizi")
		DestroySelf()~
EXIT


CHAIN IF~Global("dthaizi","GLOBAL",2)~THEN DTHAIZI HZ2
	@5
	=@6
	END
	IF ~~ THEN REPLY @7 GOTO HZ3 

CHAIN DTHAIZI HZ3
	@8
	=@9
	END
	IF ~~ THEN REPLY @10 GOTO HZ4

CHAIN DTHAIZI HZ4
	@11
	END
	IF ~~ THEN
	DO ~SetGlobal("dthaizi","GLOBAL",3)~
EXIT


CHAIN IF~Global("dthaizi","GLOBAL",3)~THEN DTHAIZI HZ5
	@12
	END
	IF ~~ THEN REPLY @13 GOTO HZ6
	IF ~~ THEN REPLY @14 GOTO HZ7
	IF ~~ THEN REPLY @15 GOTO HZ8
	IF ~Global("dtmuxue","GLOBAL",0)~ THEN REPLY @16 GOTO HZ9

CHAIN DTHAIZI HZ6
	@17
	END
	IF ~~ THEN REPLY @18 GOTO HZ6.1 
	IF ~~ THEN REPLY @19 GOTO HZ6.1 

CHAIN DTHAIZI HZ6.1
	@20
	=@21
	END
	IF ~~ THEN REPLY @22 GOTO HZ6.2

CHAIN DTHAIZI HZ6.2
	@23
	END
	IF ~~ THEN 
EXIT	

CHAIN DTHAIZI HZ7
	@24
	=@25
	END
	IF ~~ THEN REPLY @26 GOTO HZ7.1

CHAIN DTHAIZI HZ7.1
	@27
	=@28
	END
	IF ~~ THEN 
EXIT	

CHAIN DTHAIZI HZ8
	@29
	=@30
	END
	IF ~~ THEN REPLY @31 GOTO HZ8.1

CHAIN DTHAIZI HZ8.1
	@32
	END
	IF ~~ THEN 
EXIT

CHAIN DTHAIZI HZ9
	@33
	=@34
	END
	IF ~~ THEN REPLY @35 GOTO HZ9.1

CHAIN DTHAIZI HZ9.1
	@36
	END
	IF ~~ THEN 
	DO ~SetGlobal("dtmuxue","GLOBAL",1)
		SetGlobal("dtxunsh","GLOBAL",6)
		AddJournalEntry(@10018,QUEST)~
EXIT

CHAIN IF~Global("dthaizi","GLOBAL",4)~THEN DTHAIZI HZ10
	@37
	END
	IF ~~ THEN REPLY @38 GOTO HZ10.1 

CHAIN DTHAIZI HZ10.1
	@39
	=@40
	=@41
	END
	IF ~~ THEN 
	DO ~SetGlobal("dtdx01","drta03",1)
		SetGlobal("dtdx02","drta03",1)
		SetGlobal("dtdx03","drta03",1)
		SetGlobal("dthaizi","GLOBAL",5)
		CreateVisualEffectObject("SPUNHOLY","dthaizi")
		DestroySelf()~
EXIT

CHAIN IF~Global("dthaizi","GLOBAL",5)~THEN DTHAIZI HZ11
	@98
	END
	IF ~~ THEN REPLY @99  GOTO HZ12
	IF ~~ THEN REPLY @100 GOTO HZ13
	IF ~~ THEN REPLY @101 GOTO HZ14
	IF ~~ THEN REPLY @102 GOTO HZ15

CHAIN DTHAIZI HZ12
	@103
	=@104
	=@105
	END
	IF ~~ THEN REPLY @106 GOTO HZ12.1
	IF ~~ THEN REPLY @107 GOTO HZ12.1
	IF ~~ THEN REPLY @108 GOTO HZ12.1

CHAIN DTHAIZI HZ12.1
	@109
	=@110
	=@111
	END
	IF ~~ THEN 
EXIT

CHAIN DTHAIZI HZ13
	@112
	=@113
	=@114
	END
	IF ~~ THEN 
EXIT

CHAIN DTHAIZI HZ14
	@115
	=@116
	END
	IF ~~ THEN REPLY @117 GOTO HZ14.1 
	IF ~~ THEN REPLY @118 GOTO HZ14.1 

CHAIN DTHAIZI HZ14.1
	@119
	=@120
	END
	IF ~~ THEN 
EXIT

CHAIN DTHAIZI HZ15
	@121
	=@122
	END
	IF ~~ THEN 
EXIT

CHAIN IF~Global("dthaizi","GLOBAL",7)~THEN DTHAIZI HZ16
	@128
	=@129
	END
	IF ~~ THEN
	DO ~SetGlobal("dthaizi","GLOBAL",8)
		AddJournalEntry(@10022,QUEST)
		CreateVisualEffectObject("SPUNHOLY","dthaizi")
		DestroySelf()~
EXIT

CHAIN IF~Global("dthaizi","GLOBAL",8)~THEN DTHAIZI HZ17
	@130
	END
	IF ~~ THEN REPLY @131 GOTO HZ18
	IF ~~ THEN REPLY @132 GOTO HZ19
	IF ~~ THEN REPLY @153 GOTO HZ23
	IF ~~ THEN REPLY @133 GOTO HZ20

CHAIN DTHAIZI HZ18
	@134
	=@135
	=@136
	END
	IF ~~ THEN 
EXIT

CHAIN DTHAIZI HZ19
	@137
	=@138
	END
	IF ~~ THEN 
EXIT

CHAIN DTHAIZI HZ20
	@139
	=@140
	END
	IF ~~ THEN 
EXIT

CHAIN DTHAIZI HZ23
	@154
	=@155
	=@156
	END
	IF ~~ THEN 
EXIT


CHAIN IF~Global("dthaizi","GLOBAL",10)~THEN DTHAIZI HZ21
	@141
	=@142
	END
	IF ~~ THEN REPLY @143 GOTO HZ22 

CHAIN DTHAIZI HZ22
	@144
	=@145
	END
	IF ~~ THEN 
	DO ~SetGlobal("dthaizi","GLOBAL",11)
		AddJournalEntry(@10023,QUEST)
		CreateVisualEffectObject("SPUNHOLY","dthaizi")
		DestroySelf()~
EXIT

CHAIN IF~Global("dthaizi","GLOBAL",14)~THEN DTHAIZI HZ24
	@162
	=@163
	END
	IF ~~ THEN REPLY @164 GOTO HZ25  

CHAIN DTHAIZI HZ25
	@168
	=@165
	=@166
	END
	IF ~~ THEN 
	DO ~SetGlobal("dthaizi","GLOBAL",15)
		AddJournalEntry(@10024,QUEST)
		CreateVisualEffectObject("SPUNHOLY","dthaizi")
		DestroySelf()~
EXIT

CHAIN IF~Global("dthaizi","GLOBAL",16)~THEN DTHAIZI HZ26
	@169
	=@170
	=@171
	END
	IF ~~ THEN REPLY @172 GOTO HZ27  

CHAIN DTHAIZI HZ27
	@173	
	=@174
	=@175
	END
	IF ~~ THEN 	
	DO ~SetGlobal("dthaizi","GLOBAL",17)
		SetGlobal("dtxunsh","GLOBAL",8)
		SetGlobal("dtmuxue","GLOBAL",6)	
		ActionOverride("Receptable",CreateItem("dtfench",1,0,0))
		AddJournalEntry(@10025,QUEST)
		CreateVisualEffectObject("SPUNHOLY","dthaizi")
		DestroySelf()~
EXIT		
	

BEGIN DTYINXI

CHAIN IF~Global("dtjuxiang","GLOBAL",2)~THEN DTYINXI JX0
	@42
	=@43
	END
	IF ~~ THEN REPLY @45 GOTO JX1
	IF ~~ THEN REPLY @44 GOTO JX2
	IF ~~ THEN REPLY @46 GOTO JX1
	IF ~~ THEN REPLY @47 GOTO JX1
	IF ~~ THEN REPLY @48 GOTO JX1
//	IF ~~ THEN REPLY @49 GOTO JX1
	IF ~~ THEN REPLY @50 GOTO JX1
//	IF ~~ THEN REPLY @51 GOTO JX1

CHAIN DTYINXI JX1
	@52
	=@53
	END
	IF ~~ THEN 
	DO ~CreateCreature("GOLIRO01",[668.578],0)
		CreateVisualEffectObject("SPUNHOLY","DTYINXI")
		DestroySelf()~
EXIT	

CHAIN DTYINXI JX2
	@54
	=@55
	END
	IF ~~ THEN 
	DO ~SetGlobal("dtdx02","drta03",2)
		SetGlobal("dtdx03","drta03",2)
		CreateVisualEffectObject("SPUNHOLY","DTYINXI")
		DestroySelf()~
EXIT


CHAIN IF~Global("dtjuxiang","GLOBAL",4)~THEN DTYINXI JX3
	@42
	=@56
	END
//	IF ~~ THEN REPLY @57 GOTO JX4
	IF ~~ THEN REPLY @58 GOTO JX4
	IF ~~ THEN REPLY @59 GOTO JX4
//	IF ~~ THEN REPLY @60 GOTO JX4
	IF ~~ THEN REPLY @61 GOTO JX4
	IF ~~ THEN REPLY @62 GOTO JX4
	IF ~~ THEN REPLY @63 GOTO JX5
	IF ~~ THEN REPLY @64 GOTO JX4

CHAIN DTYINXI JX4
	@65
	=@53
	END
	IF ~~ THEN 
	DO ~CreateCreature("GOLIRO01",[668.578],0)
		CreateVisualEffectObject("SPUNHOLY","DTYINXI")
		DestroySelf()~
EXIT	

CHAIN DTYINXI JX5
	@66
	=@55
	END
	IF ~~ THEN 
	DO ~SetGlobal("dtdx03","drta03",3)
		SetGlobal("dtdx01","drta03",2)
		CreateVisualEffectObject("SPUNHOLY","DTYINXI")
		DestroySelf()~
EXIT


CHAIN IF~Global("dtjuxiang","GLOBAL",6)~THEN DTYINXI JX6
	@42
	=@67
	END
//	IF ~~ THEN REPLY @68 GOTO JX7
	IF ~~ THEN REPLY @69 GOTO JX7
	IF ~~ THEN REPLY @70 GOTO JX7
	IF ~~ THEN REPLY @71 GOTO JX8
	IF ~~ THEN REPLY @72 GOTO JX7
//	IF ~~ THEN REPLY @73 GOTO JX7
	IF ~~ THEN REPLY @74 GOTO JX7
	IF ~~ THEN REPLY @75 GOTO JX7

CHAIN DTYINXI JX7
	@76
	=@53
	END
	IF ~~ THEN 
	DO ~CreateCreature("GOLIRO01",[668.578],0)
		CreateVisualEffectObject("SPUNHOLY","DTYINXI")
		DestroySelf()~
EXIT

CHAIN DTYINXI JX8
	@77
	=@78
	END
	IF ~~ THEN 
	DO ~SetGlobal("dtdx01","drta03",3)
		CreateVisualEffectObject("SPUNHOLY","DTYINXI")
		DestroySelf()
		StartCutSceneMode()
		StartCutScene("DTCUTA1")~
EXIT


BEGIN DTLAONU
	
CHAIN IF~OR(2) Global("dtlaonu","GLOBAL",0) Global("dtlaonu","GLOBAL",1)~THEN DTLAONU LN0
	@79
	END
	IF ~~ THEN REPLY @80 GOTO LN1
	IF ~~ THEN REPLY @81 GOTO LN2
	IF ~~ THEN REPLY @82 GOTO LN3
	IF ~Global("dtlaonu","GLOBAL",0)~ THEN REPLY @83 GOTO LN4
	IF ~Global("dtlaonu","GLOBAL",1) PartyHasItem("dtzhito")~ THEN REPLY @94 GOTO LN5		
	IF ~OR(2) PartyHasItem("dtdunup") PartyHasItem("dtdundn")~ THEN REPLY @191 GOTO LN6
	IF ~PartyHasItem("dtdunpai")~ THEN REPLY @198 GOTO LN8

CHAIN DTLAONU LN1
	@84
	END
	IF ~~ THEN REPLY @85 GOTO LN1.1 

CHAIN DTLAONU LN1.1
	@86
	=@87
	END
	IF ~~ THEN 
EXIT

CHAIN DTLAONU LN2
	@88
	=@89
	END
	IF ~~ THEN 
EXIT

CHAIN DTLAONU LN3
	@90
	=@91
	END
	IF ~~ THEN 
EXIT

CHAIN DTLAONU LN4
	@92
	=@93
	END
	IF ~~ THEN 
	DO ~SetGlobal("dtlaonu","GLOBAL",1)
		AddJournalEntry(@10029,QUEST)~
EXIT

CHAIN DTLAONU LN5
	@95
	=@96
	=@97
	END
	IF ~~ THEN 
	DO ~SetGlobal("dtlaonu","GLOBAL",2)
		SetGlobal("DTLAONU","DRTA04",3)
		TakePartyItemNum("dtzhito",1)
		DestroyItem("dtzhito") 
		GiveItemCreate("dtzhihu",Player1,1,0,0)
		AddExperienceParty(2500)
		EraseJournalEntry(@10029)
		AddJournalEntry(@10030,QUEST_DONE)
		CreateVisualEffectObject("SPUNHOLY","DTLAONU")
		DestroySelf()~
EXIT

CHAIN DTLAONU LN6
	@193
	=@194
	END
	IF ~~ THEN REPLY @195 GOTO LN7

CHAIN DTLAONU LN7
	@196
	=@197
	END
	IF ~~ THEN 
EXIT

CHAIN DTLAONU LN8
	@199
	=@200
	END
	IF ~~ THEN 
EXIT
	

BEGIN DTWUYAO
	
CHAIN IF~Global("dtwuyao","drta05",1)~THEN DTWUYAO WY0
	@123
	END	
	IF ~~ THEN REPLY @124 GOTO WY1 	
	IF ~~ THEN REPLY @125 GOTO WY1 	

CHAIN DTWUYAO WY1		
	@126
	=@127
	END	
	IF ~~ THEN 
	DO ~ChangeEnemyAlly("dtwuyao",ENEMY)~
EXIT
	
BEGIN DTJINGF
BEGIN DTJINGM

CHAIN IF~Global("dtarea06","drta06",2)~THEN DTJINGM JN0	
	@145	
	== DTJINGM @146
	== DTJINGF @147
	== DTJINGM @148
	== DTJINGF @149
	== DTJINGM @150
	== DTJINGF @151
	== DTJINGM @152
	END
	IF ~~ THEN 
	DO ~CreateVisualEffectObject("SPUNHOLY","DTJINGM")
		CreateVisualEffectObject("SPUNHOLY","DTJINGF")
		ActionOverride("DTJINGF",DestroySelf())
		ActionOverride("DTJINGM",DestroySelf())~
EXIT


BEGIN DTFUQIN

CHAIN IF~Global("dtarea07","drta07",1)~THEN DTFUQIN FQ2
	@190
	END
	IF ~~ THEN 
EXIT


CHAIN IF~Global("dtarea07","drta07",2)~THEN DTFUQIN FQ0
	@157
	=@167
	=@158
	END
	IF ~~ THEN REPLY @159 GOTO FQ1

CHAIN DTFUQIN FQ1
	@160
	=@161
	END
	IF ~~ THEN 
	DO ~SetGlobal("dtarea07","drta07",3)
		StartCutSceneMode()
		StartCutScene("DTCUTA2")~
EXIT


BEGIN DTXIGOU

CHAIN IF~OR(2) Global("dtxigou","drta05",0) Global("dtxigou","drta05",1)~THEN DTXIGOU XG0	
	@176
	END
	IF ~PartyHasItem("dtgougt") Global("dtxigou","drta05",1)~ THEN REPLY @181 GOTO XG5
	IF ~Global("dtxigou","drta05",0)~ THEN REPLY @177 GOTO XG1	
	IF ~Global("dtxigou","drta05",0)~ THEN REPLY @178 GOTO XG2	
	IF ~Global("dtxigou","drta05",1)~ THEN REPLY @177 GOTO XG3	
	IF ~Global("dtxigou","drta05",1)~ THEN REPLY @178 GOTO XG4

CHAIN DTXIGOU XG1	
	@179
	END
	IF ~~ THEN REPLY @178 GOTO XG2 

CHAIN DTXIGOU XG2
	@180
	END
	IF ~~ THEN 
	DO ~SetGlobal("dtxigou","drta05",1)
		AddJournalEntry(@10026,QUEST)~
EXIT

CHAIN DTXIGOU XG3	
	@179
	END
	IF ~~ THEN REPLY @178 GOTO XG4 

CHAIN DTXIGOU XG4
	@180
	END
	IF ~~ THEN 
EXIT

CHAIN DTXIGOU XG5
	@182
	=@183
	END
	IF ~~ THEN REPLY @184 GOTO XG6 
	IF ~~ THEN REPLY @185 GOTO XG6 

CHAIN DTXIGOU XG6
	@186
	END
	IF ~~ THEN REPLY @187 GOTO XG7  

CHAIN DTXIGOU XG7
	@188
	=@189
	END
	IF ~~ THEN 
	DO ~SetGlobal("dtxigou","drta05",2)
		AddExperienceParty(2000)
		TakePartyItemNum("dtgougt",1)
		DestroyItem("dtgougt") 
		GiveItemCreate("dthuash",Player1,5,0,0)
		EraseJournalEntry(@10026)
		AddJournalEntry(@10027,QUEST_DONE)
		CreateVisualEffectObject("SPUNHOLY","DTXIGOU")
		DestroySelf()~
EXIT








