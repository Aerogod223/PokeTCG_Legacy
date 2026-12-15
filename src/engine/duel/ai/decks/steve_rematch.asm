; Steve's Grandmaster rematch deck.
; The AI dumps its resources into keeping ZapdosLv68 in play and replaying it,
; so that Peal of Thunder triggers as many times as possible.
AIActionTable_SteveRematch:
	dw AIDoTurn_LegendaryZapdos     ; .do_turn (unused)
	dw AIDoTurn_LegendaryZapdos     ; .do_turn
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
	db ZAPDOS_LV68
	db CHANSEY
	db $00

.list_bench
	db ZAPDOS_LV68
	db CHANSEY
	db $00

.list_play_hand
	db ZAPDOS_LV68
	db CHANSEY
	db $00

.list_retreat
	ai_retreat ZAPDOS_LV68, -8
	ai_retreat CHANSEY,    -4
	db $00

.list_energy
	ai_energy ZAPDOS_LV68, 3, +5
	ai_energy CHANSEY,     1, -2
	db $00

.list_prize
	db ZAPDOS_LV68
	db $00

.store_list_pointers
	store_list_pointer wAICardListAvoidPrize, .list_prize
	store_list_pointer wAICardListArenaPriority, .list_arena
	store_list_pointer wAICardListBenchPriority, .list_bench
	store_list_pointer wAICardListPlayFromHandPriority, .list_play_hand
	store_list_pointer wAICardListRetreatBonus, .list_retreat
	store_list_pointer wAICardListEnergyBonus, .list_energy
	ret
