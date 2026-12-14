; Courtney's Grandmaster rematch deck.
; The AI stalls and mills with Moltres, Chansey, Lickitung and Magmar,
; and is configured to keep those Pokémon in the Active spot.
AIActionTable_CourtneyRematch:
	dw AIDoTurn_LegendaryMoltres    ; .do_turn (unused)
	dw AIDoTurn_LegendaryMoltres    ; .do_turn
	dw .start_duel
	dw AIDecideBenchPokemonToSwitchTo ; .forced_switch
	dw AIDecideBenchPokemonToSwitchTo ; .ko_switch
	dw AIPickPrizeCards            ; .take_prize

.start_duel
	call InitAIDuelVars
	call .store_list_pointers
	call SetUpBossStartingHandAndDeck
	call TrySetUpBossStartingPlayArea
	ret nc ; Play Area set up was successful
	jp AIPlayInitialBasicCards

.list_arena
	db CHANSEY
	db MOLTRES_LV37
	db MOLTRES_LV35
	db LICKITUNG
	db MAGMAR_LV31
	db $00

.list_bench
	db MOLTRES_LV37
	db MOLTRES_LV35
	db CHANSEY
	db LICKITUNG
	db $00

.list_play_hand
	db MOLTRES_LV37
	db MOLTRES_LV35
	db CHANSEY
	db LICKITUNG
	db MAGMAR_LV31
	db $00

.list_energy
	ai_energy CHANSEY,      2, +0
	ai_energy MAGMAR_LV31,  1, +0
	ai_energy MOLTRES_LV35, 2, +0
	ai_energy MOLTRES_LV37, 2, +0
	ai_energy LICKITUNG,    1, +0
	db $00

.list_prize
	db MOLTRES_LV37
	db CHANSEY
	db $00

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_play_hand
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
