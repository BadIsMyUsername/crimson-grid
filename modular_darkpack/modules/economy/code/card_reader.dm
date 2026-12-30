/obj/item/card_reader
	name = "card reader"
	desc = "Used to send money to a bank account."
	icon = 'modular_darkpack/modules/deprecated/icons/items.dmi'
	icon_state = "card1"
	item_flags = NOBLUDGEON
	w_class = WEIGHT_CLASS_SMALL
	resistance_flags = FIRE_PROOF | ACID_PROOF
	ONFLOOR_ICON_HELPER('modular_darkpack/modules/deprecated/icons/onfloor.dmi')
	slot_flags = NONE

	var/datum/bank_account/connected_account


/obj/item/card_reader/examine(mob/user)
	. = ..()
	if(connected_account)
		. += span_notice("The card reader is currently connected to bank ID: [connected_account.account_id].")
		. += span_notice("The bank account has: [connected_account.account_balance]")


/obj/item/card_reader/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	. = ..()
	//take money from card, put in bank account
	if(istype(tool, /obj/item/card/credit))
		var/obj/item/card/credit/user_card = tool
		playsound(src, 'sound/machines/buzz/buzz-sigh.ogg', 40, FALSE)
		if(!connected_account)
			connected_account = user_card.registered_account

	//if(istype(tool, /obj/item/card/credit))

/obj/item/card_reader/multitool_act(mob/living/user, obj/item/tool)
	if(connected_account)
		user.visible_message(span_notice("[user] disconnects the bank account from \the [src]."), span_notice("You disconnect the bank account from \the [src]."))
		connected_account = null


//Use card reader on supply console to link it to the cargo account

//enter your pin to complete the transaction - after entering amount of money to send


/obj/item/card_reader/cargo_reader
	name = "cargo card reader"
	desc = "Used to send money to a bank account. This one is connected directly to the supply budget."

	var/cargo_account = ACCOUNT_CAR

/obj/item/card_reader/cargo_reader/Initialize(mapload)
	. = ..()
	connected_account = SSeconomy.get_dep_account(cargo_account)

/*
/obj/item/stack/attack_hand_secondary(mob/user, modifiers)
	. = ..()
	if(. == SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN)
		return

	if(is_cyborg || !user.can_perform_action(src, NEED_DEXTERITY))
		return SECONDARY_ATTACK_CONTINUE_CHAIN
	if(is_zero_amount(delete_if_zero = TRUE))
		return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN
	var/max = get_amount()
	var/stackmaterial = tgui_input_number(user, "How many sheets do you wish to take out of this stack?", "Stack Split", max_value = max)
	if(!stackmaterial || QDELETED(user) || QDELETED(src) || !usr.can_perform_action(src, FORBID_TELEKINESIS_REACH))
		return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN
	split_n_take(user, stackmaterial)
	to_chat(user, span_notice("You take [stackmaterial] sheets out of the stack."))
	return SECONDARY_ATTACK_CANCEL_ATTACK_CHAIN
*/

/*
/obj/machinery/computer/cargo/item_interaction(mob/living/user, obj/item/tool, list/modifiers)
	// DARKPACK EDIT ADD START - CARGO
	if(iscash(tool))
		var/datum/bank_account/bank = SSeconomy.get_dep_account(cargo_account)
		if(!bank)
			return ITEM_INTERACT_BLOCKING
		var/dolla = tool.get_item_credit_value()
		to_chat(user, span_notice("You insert [dolla] [MONEY_NAME] into [src]."))
		bank.adjust_money(dolla, "Supply Console: Deposit")
		to_chat(usr, span_notice("You have deposited [dolla] [MONEY_NAME] into the account. The new balance is [bank.account_balance] [MONEY_NAME]."))
		qdel(tool)
		return ITEM_INTERACT_SUCCESS
	// DARKPACK EDIT ADD END
	if(!istype(tool, /obj/item/trade_chip))
		return NONE
	var/obj/item/trade_chip/contract = tool
	contract.try_to_unlock_contract(user)
	return ITEM_INTERACT_SUCCESS
*/
