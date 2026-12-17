; PC menu code moved out of the Overworld Scripting bank to free up space.
; The entry points are kept as trampolines in engine/overworld/overworld.asm.

_PCMenu:
	ld a, MUSIC_PC_MAIN_MENU
	call PlaySong
	farcall Func_c241
	call _Func_c915
	call DoFrameIfLCDEnabled
	ldtx hl, TurnedPCOnText
	call PrintScrollableText_NoTextBoxLabel
	call _DisplayPCMenu
.loop
	ld a, 1 << AUTO_CLOSE_TEXTBOX
	farcall SetOverworldNPCFlags
.wait_input
	call DoFrameIfLCDEnabled
	call HandleMenuInput
	jr nc, .wait_input
	ld a, e
	ld [wSelectedPCMenuItem], a
	ldh a, [hCurMenuItem]
	cp e
	jr nz, .exit
	cp $4
	jr z, .exit
	farcall Func_c2a3
	ld a, [wSelectedPCMenuItem]
	ld hl, PointerTable_c846
	call JumpToFunctionInTable
	ld hl, DisplayPCMenu
	farcall ReturnToOverworldWithCallback
	jr .loop
.exit
	farcall CloseTextBox
	call DoFrameIfLCDEnabled
	ldtx hl, TurnedPCOffText
	call _Func_c891
	farcall CloseAdvancedDialogueBox
	xor a
	ld [wSongOverride], a
	jp PlayDefaultSong

PointerTable_c846:
	dw PCMenu_CardAlbum
	dw PCMenu_ReadMail
	dw PCMenu_Glossary
	dw PCMenu_Print


; preserves bc and de
_DisplayPCMenu:
	ld a, [wSelectedPCMenuItem]
	ld hl, PCMenuParams
	farcall InitAndPrintMenu
	ret


PCMenu_CardAlbum:
	xor a
	ldh [hSCX], a
	ldh [hSCY], a
	call Set_OBJ_8x16
	call SetDefaultPalettes
	farcall CardAlbum
	jp Set_OBJ_8x8


PCMenu_ReadMail:
	farcall _PCMenu_ReadMail
	ret


PCMenu_Glossary:
	farcall _PCMenu_Glossary
	ret


PCMenu_Print:
	xor a
	ldh [hSCX], a
	ldh [hSCY], a
	call Set_OBJ_8x16
	call SetDefaultPalettes
	farcall HandlePrinterMenu
	call Set_OBJ_8x8
	farcall WhiteOutDMGPals
	jp DoFrameIfLCDEnabled


; input:
;	hl = text ID
_Func_c891:
	push hl
	ld a, [wOverworldNPCFlags]
	bit AUTO_CLOSE_TEXTBOX, a
	jr z, .asm_c8a1
	ld hl, wd3b9
	ld a, [hli]
	or [hl]
	jr z, .asm_c8a1
	farcall CloseTextBox

.asm_c8a1
	xor a
	ld hl, wd3b9
	ld [hli], a
	ld [hl], a
	pop hl
	ld a, 1 << AUTO_CLOSE_TEXTBOX
	farcall SetOverworldNPCFlags
	farcall Func_c241
	call _Func_c915
	call DoFrameIfLCDEnabled
	jp PrintScrollableText_NoTextBoxLabel


; preserves all registers except af
; input:
;	hl = ID of the text to print before yes/no
_Func_c8ed:
	push hl
	push bc
	push de
	push hl
	ld a, 1 << AUTO_CLOSE_TEXTBOX
	farcall SetOverworldNPCFlags
	call _Func_c915
	call DoFrameIfLCDEnabled
	pop hl
	ld a, l
	or h
	jr z, .asm_c90e
	push hl
	xor a
	ld hl, wd3b9
	ld [hli], a
	ld [hl], a
	pop hl
	call YesOrNoMenuWithText
	jr .asm_c911

.asm_c90e
	call YesOrNoMenu

.asm_c911
	pop de
	pop bc
	pop hl
	ret


; preserves all registers except af
_Func_c915:
	push bc
	push de
	lb de, $00, $0c
	lb bc, $14, $06
	call AdjustCoordinatesForBGScroll
	farcall Func_c3ca
	pop de
	pop bc
	ret
