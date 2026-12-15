AIActionTable_RematchImakuni:
	dw AIMainTurnLogic
	dw AIMainTurnLogic
	dw .start_duel
	dw AIDecideBenchPokemonToSwitchTo
	dw AIDecideBenchPokemonToSwitchTo
	dw AIPickPrizeCards

.start_duel
	call InitAIDuelVars
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_bench
	store_list_pointer wAICardListRetreatBonus, .list_retreat
	store_list_pointer wAICardListEnergyBonus, .list_energy
	call SetUpBossStartingHandAndDeck
	call TrySetUpBossStartingPlayArea
	ret nc
	jp AIPlayInitialBasicCards

; Mewtwo recycles Imakuni? for Powerful Confusion; Aerodactyl and Mr. Mime stay in support.
.list_arena
	db IMAKUNIS_MEWTWO, MEWTWO_LV60, MR_MIME, DITTO_LV20, MEW_LV15, AERODACTYL, $00
.list_bench
	db AERODACTYL, MR_MIME, IMAKUNIS_MEWTWO
	db MEWTWO_LV60, MEW_LV15, DITTO_LV20, $00
.list_retreat
	ai_retreat IMAKUNIS_MEWTWO, -2
	ai_retreat AERODACTYL, +2
	ai_retreat MR_MIME, +1
	db $00
.list_energy
	ai_energy IMAKUNIS_MEWTWO, 4, +3
	ai_energy MEWTWO_LV60, 4, +2
	ai_energy MEW_LV15, 2, +1
	ai_energy DITTO_LV20, 4, +1
	ai_energy MR_MIME, 2, +0
	ai_energy AERODACTYL, 2, +0
	db $00
.list_prize
	db IMAKUNIS_MEWTWO, IMAKUNI_CARD, $00
