--- STEAMODDED HEADER
--- MOD_NAME: It's Greek To Me
--- MOD_ID: its_greek_to_me
--- MOD_AUTHOR: [Prince_Tormar]
--- MOD_DESCRIPTION: Greek mythology expansion - 15 Olympian Jokers, Gaia and Uranus planets, Holy and Undead enhancements, Charon and Mount Olympus tarots, and The Gods Deck.
--- PRIORITY: 0
--- BADGE_COLOUR: 3f7fd1
--- PREFIX: igtm
--- VERSION: 0.1.0
--- DEPENDENCIES: [Steamodded (>=26.829.*)]

-- ===========================================================================
--  IT'S GREEK TO ME
--  Every card key is prefixed automatically by Steamodded's `prefix = igtm`,
--  so `key = "zeus"` becomes `j_igtm_zeus`, `key = "holy"` becomes
--  `m_igtm_holy`, and so on.
-- ===========================================================================

SMODS.Atlas {
    key = "igtm_jokers",
    path = "igtm_jokers.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "igtm_consumables",
    path = "igtm_consumables.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "igtm_enhancements",
    path = "igtm_enhancements.png",
    px = 71,
    py = 95,
}

SMODS.Atlas {
    key = "igtm_decks",
    path = "igtm_decks.png",
    px = 71,
    py = 95,
}

-- The two see-through watermarks drawn on top of a card that has been
-- enchanted: the star (Holy) at {x=0,y=0} and the skull (Undead) at {x=1,y=0}.
SMODS.Atlas {
    key = "igtm_enhancement_wm",
    path = "igtm_enhancement_wm.png",
    px = 71,
    py = 95,
}

-- ---------------------------------------------------------------------------
--  Helpers
-- ---------------------------------------------------------------------------

-- Cards that score from the played hand, in play order.
local function scoring_cards(context)
    if context.scoring_hand then return context.scoring_hand end
    return context.full_hand or {}
end

-- True when the played hand contains at least `n` cards of rank `id`.
local function rank_count(hand, id)
    local n = 0
    for _, c in ipairs(hand) do
        if c:get_id() == id then n = n + 1 end
    end
    return n
end

-- Is this card the given suit?  `true_suit` keeps wild cards honest.
local function is_suit(card, suit)
    return card:is_suit(suit, true, true)
end

-- Is this a "red" card (heart or diamond)?
local function is_red(card)
    return is_suit(card, "Hearts") or is_suit(card, "Diamonds")
end

-- Which of the Olympian suit jokers does this suit belong to?
local SUIT_OF = {
    Hearts = "aphrodite",
    Spades = "hephaestus",
    Diamonds = "hermes",
    Clubs = "hades",
}

-- Build the shared "suit joker" behaviour: X2 Mult for its own suit,
-- +2 Mult for everything else.
local function suit_joker(suit)
    return {
        calculate = function(self, card, context)
            if context.individual and context.cardarea == G.play then
                if is_suit(context.other_card, suit) then
                    return {
                        x_mult = card.ability.extra.xmult,
                        card = card,
                    }
                end
                return {
                    mult = card.ability.extra.mult,
                    card = card,
                }
            end
        end,
    }
end

-- ---------------------------------------------------------------------------
--  JOKERS - the Olympians
-- ---------------------------------------------------------------------------

-- ZEUS - shuffles all jokers, X2 Mult
SMODS.Joker {
    key = "zeus",
    name = "Zeus",
    pos = { x = 0, y = 0 },
    atlas = "igtm_jokers",
    rarity = 3,
    cost = 8,
    unlocked = true,
    discovered = false,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    config = { extra = { xmult = 2 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult } }
    end,

    calculate = function(self, card, context)
        if context.joker_main and not context.blueprint then
            G.E_MANAGER:add_event(Event({
                func = function()
                    if G.jokers then G.jokers:shuffle("igtm_zeus") end
                    return true
                end,
            }))
            return {
                x_mult = card.ability.extra.xmult,
                message = localize { type = "variable", key = "a_xmult", vars = { card.ability.extra.xmult } },
            }
        end
    end,
}

-- HERA - X3 Mult with a King and a Queen; a Queen with a Jack and no King
--        destroys this Joker.
SMODS.Joker {
    key = "hera",
    name = "Hera",
    pos = { x = 1, y = 0 },
    atlas = "igtm_jokers",
    rarity = 2,
    cost = 6,
    unlocked = true,
    discovered = false,
    blueprint_compat = true,
    eternal_compat = false,
    perishable_compat = true,
    config = { extra = { xmult = 3 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult } }
    end,

    calculate = function(self, card, context)
        if context.before and context.main_eval then
            local hand = context.full_hand or {}
            local kings = rank_count(hand, 13)
            local queens = rank_count(hand, 12)
            local jacks = rank_count(hand, 11)

            if kings > 0 and queens > 0 then
                card.ability.extra.hera_boost = true
            elseif queens > 0 and jacks > 0 and kings == 0 then
                card.ability.extra.hera_boost = false
                if not context.blueprint then
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            SMODS.destroy_cards(card)
                            return true
                        end,
                    }))
                end
            else
                card.ability.extra.hera_boost = false
            end
            return nil, true
        end

        if context.joker_main and card.ability.extra.hera_boost then
            return {
                x_mult = card.ability.extra.xmult,
                message = localize { type = "variable", key = "a_xmult", vars = { card.ability.extra.xmult } },
            }
        end
    end,
}

-- POSEIDON - red cards give +3 Mult
SMODS.Joker {
    key = "poseidon",
    name = "Poseidon",
    pos = { x = 2, y = 0 },
    atlas = "igtm_jokers",
    rarity = 1,
    cost = 5,
    unlocked = true,
    discovered = false,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    config = { extra = { mult = 3 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.mult } }
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            if is_red(context.other_card) then
                return {
                    mult = card.ability.extra.mult,
                    card = card,
                }
            end
        end
    end,
}

-- DEMETER - raises one random played card's rank by 1; $10 if it becomes an Ace
SMODS.Joker {
    key = "demeter",
    name = "Demeter",
    pos = { x = 3, y = 0 },
    atlas = "igtm_jokers",
    rarity = 2,
    cost = 6,
    unlocked = true,
    discovered = false,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    config = { extra = { dollars = 10 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.dollars } }
    end,

    calculate = function(self, card, context)
        if context.before and context.main_eval and not context.blueprint then
            local hand = context.full_hand or {}
            if #hand == 0 then return end
            local target = pseudorandom_element(hand, pseudoseed("igtm_demeter"))
            if not target then return end

            local suits = { "Hearts", "Diamonds", "Clubs", "Spades" }
            local suit = "Hearts"
            for _, s in ipairs(suits) do
                if is_suit(target, s) then suit = s break end
            end

            local new_id = math.min((target:get_id() or 2) + 1, 14)
            local rank_key = ({
                [10] = "T", [11] = "J", [12] = "Q", [13] = "K", [14] = "A",
            })[new_id] or tostring(new_id)
            local suit_prefix = ({ Hearts = "H", Diamonds = "D", Clubs = "C", Spades = "S" })[suit]
            local card_key = suit_prefix .. "_" .. rank_key

            if G.P_CARDS and G.P_CARDS[card_key] then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        target:flip()
                        target:set_base(G.P_CARDS[card_key])
                        target:flip()
                        target:juice_up(0.3, 0.3)
                        return true
                    end,
                }))
            end

            if new_id == 14 then
                G.E_MANAGER:add_event(Event({
                    trigger = "after",
                    delay = 0.6,
                    func = function()
                        ease_dollars(card.ability.extra.dollars)
                        card_eval_status_text(card, "dollars", card.ability.extra.dollars)
                        return true
                    end,
                }))
            end
            return nil, true
        end
    end,
}

-- APOLLO - X2 Chips
SMODS.Joker {
    key = "apollo",
    name = "Apollo",
    pos = { x = 4, y = 0 },
    atlas = "igtm_jokers",
    rarity = 2,
    cost = 6,
    unlocked = true,
    discovered = false,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    config = { extra = { xchips = 2 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xchips } }
    end,

    calculate = function(self, card, context)
        if context.joker_main then
            return {
                x_chips = card.ability.extra.xchips,
                message = localize { type = "variable", key = "a_xchips", vars = { card.ability.extra.xchips } },
            }
        end
    end,
}

-- ARTEMIS - draws 2 extra cards when a hand is played; if either is a 2,
--           destroy both and gain $5
SMODS.Joker {
    key = "artemis",
    name = "Artemis",
    pos = { x = 5, y = 0 },
    atlas = "igtm_jokers",
    rarity = 2,
    cost = 6,
    unlocked = true,
    discovered = false,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    config = { extra = { draws = 2, dollars = 5 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.draws, card.ability.extra.dollars } }
    end,

    calculate = function(self, card, context)
        if context.after and context.main_eval and not context.blueprint then
            local drawn = {}
            for i = 1, card.ability.extra.draws do
                if #G.deck.cards > 0 and #G.hand.cards < G.hand.config.card_limit then
                    local c = draw_card(G.deck, G.hand, 100, "up", true)
                    if c then drawn[#drawn + 1] = c end
                end
            end

            local twos = {}
            for _, c in ipairs(drawn) do
                if c and c:get_id() == 2 then twos[#twos + 1] = c end
            end

            if #twos > 0 then
                G.E_MANAGER:add_event(Event({
                    trigger = "after",
                    delay = 0.5,
                    func = function()
                        SMODS.destroy_cards(twos)
                        ease_dollars(card.ability.extra.dollars)
                        card_eval_status_text(card, "dollars", card.ability.extra.dollars)
                        return true
                    end,
                }))
            end
            return nil, true
        end
    end,
}

-- ARES - all cards held in hand gain +2 Chips and +1 Mult permanently
SMODS.Joker {
    key = "ares",
    name = "Ares",
    pos = { x = 6, y = 0 },
    atlas = "igtm_jokers",
    rarity = 2,
    cost = 7,
    unlocked = true,
    discovered = false,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    config = { extra = { chips = 2, mult = 1 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.chips, card.ability.extra.mult } }
    end,

    calculate = function(self, card, context)
        if context.after and context.main_eval and not context.blueprint then
            local any = false
            for _, c in ipairs(G.hand.cards) do
                c.ability.perma_bonus = (c.ability.perma_bonus or 0) + card.ability.extra.chips
                c.ability.perma_mult = (c.ability.perma_mult or 0) + card.ability.extra.mult
                any = true
            end
            if any then
                return {
                    extra = { message = localize("k_upgrade_ex"), colour = G.C.MULT },
                    card = card,
                }
            end
            return nil, true
        end
    end,
}

-- APHRODITE - hearts X2 Mult, everything else +2 Mult
SMODS.Joker {
    key = "aphrodite",
    name = "Aphrodite",
    pos = { x = 7, y = 0 },
    atlas = "igtm_jokers",
    rarity = 2,
    cost = 6,
    unlocked = true,
    discovered = false,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    config = { extra = { xmult = 2, mult = 2 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult, card.ability.extra.mult } }
    end,
    calculate = suit_joker("Hearts").calculate,
}

-- HEPHAESTUS - spades X2 Mult, everything else +2 Mult
SMODS.Joker {
    key = "hephaestus",
    name = "Hephaestus",
    pos = { x = 8, y = 0 },
    atlas = "igtm_jokers",
    rarity = 2,
    cost = 6,
    unlocked = true,
    discovered = false,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    config = { extra = { xmult = 2, mult = 2 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult, card.ability.extra.mult } }
    end,
    calculate = suit_joker("Spades").calculate,
}

-- HERMES - diamonds X2 Mult, everything else +2 Mult
SMODS.Joker {
    key = "hermes",
    name = "Hermes",
    pos = { x = 9, y = 0 },
    atlas = "igtm_jokers",
    rarity = 2,
    cost = 6,
    unlocked = true,
    discovered = false,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    config = { extra = { xmult = 2, mult = 2 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult, card.ability.extra.mult } }
    end,
    calculate = suit_joker("Diamonds").calculate,
}

-- HADES - clubs X2 Mult, everything else +2 Mult
SMODS.Joker {
    key = "hades",
    name = "Hades",
    pos = { x = 10, y = 0 },
    atlas = "igtm_jokers",
    rarity = 2,
    cost = 6,
    unlocked = true,
    discovered = false,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    config = { extra = { xmult = 2, mult = 2 } },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult, card.ability.extra.mult } }
    end,
    calculate = suit_joker("Clubs").calculate,
}

-- DIONYSUS - random Mult between -5 and 20; "I'm not that drunk!" test
SMODS.Joker {
    key = "dionysus",
    name = "Dionysus",
    pos = { x = 11, y = 0 },
    atlas = "igtm_jokers",
    rarity = 2,
    cost = 5,
    unlocked = true,
    discovered = false,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    config = { extra = { min = -5, max = 20 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.min, card.ability.extra.max } }
    end,

    calculate = function(self, card, context)
        if context.joker_main then
            local roll = pseudorandom("igtm_dionysus", card.ability.extra.min, card.ability.extra.max)
            if roll == 0 then
                return {
                    message = "I'm not that drunk!",
                    colour = G.C.BLUE,
                }
            end
            return {
                mult = roll,
                card = card,
            }
        end
    end,
}

-- HESTIA - a pair gives all scoring cards +2.5 Chips permanently
SMODS.Joker {
    key = "hestia",
    name = "Hestia",
    pos = { x = 12, y = 0 },
    atlas = "igtm_jokers",
    rarity = 2,
    cost = 6,
    unlocked = true,
    discovered = false,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    config = { extra = { chips = 2.5 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.chips } }
    end,

    calculate = function(self, card, context)
        if context.after and context.main_eval and not context.blueprint then
            local hand = context.full_hand or {}
            local counts = {}
            local has_pair = false
            for _, c in ipairs(hand) do
                local id = c:get_id()
                counts[id] = (counts[id] or 0) + 1
                if counts[id] >= 2 then has_pair = true end
            end
            if not has_pair then return nil, true end

            local any = false
            for _, c in ipairs(scoring_cards(context)) do
                c.ability.perma_bonus = (c.ability.perma_bonus or 0) + card.ability.extra.chips
                any = true
            end
            if any then
                return {
                    extra = { message = localize("k_upgrade_ex"), colour = G.C.CHIPS },
                    card = card,
                }
            end
            return nil, true
        end
    end,
}

-- CHAOS - each hand rolls one of six effects and shows which one it rolled
local CHAOS_EFFECTS = {
    { key = "xmult", label = "X10 Mult" },
    { key = "xminus", label = "X-2 Mult" },
    { key = "discard", label = "Discard one played card" },
    { key = "nothing", label = "Does nothing" },
    { key = "dollars", label = "+$20" },
    { key = "debt", label = "-$20" },
}

SMODS.Joker {
    key = "chaos",
    name = "Chaos",
    pos = { x = 13, y = 0 },
    atlas = "igtm_jokers",
    rarity = 3,
    cost = 8,
    unlocked = true,
    discovered = false,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    config = { extra = { xmult = 10, xmult_down = 2, dollars = 20 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult, card.ability.extra.xmult_down, card.ability.extra.dollars } }
    end,

    calculate = function(self, card, context)
        if context.before and context.main_eval and not context.blueprint then
            local pick = pseudorandom_element(CHAOS_EFFECTS, pseudoseed("igtm_chaos"))
            card.ability.extra.chaos_pick = pick and pick.key or "nothing"
            card.ability.extra.chaos_label = pick and pick.label or "Does nothing"
            return {
                message = card.ability.extra.chaos_label,
                colour = G.C.PURPLE,
            }, true
        end

        if context.joker_main then
            local pick = card.ability.extra.chaos_pick
            if pick == "xmult" then
                return {
                    x_mult = card.ability.extra.xmult,
                    message = localize { type = "variable", key = "a_xmult", vars = { card.ability.extra.xmult } },
                }
            elseif pick == "xminus" then
                return {
                    x_mult = 1 / card.ability.extra.xmult_down,
                    message = localize { type = "variable", key = "a_xmult_minus", vars = { card.ability.extra.xmult_down } },
                }
            elseif pick == "dollars" then
                return { dollars = card.ability.extra.dollars }
            elseif pick == "debt" then
                return { dollars = -card.ability.extra.dollars }
            end
        end
    end,
}

-- ===========================================================================
--  PLANET CARDS
-- ===========================================================================

-- GAIA - levels up Full House (+3 Mult and +35 Chips per level)
SMODS.Consumable {
    key = "gaia",
    name = "Gaia",
    set = "Planet",
    pos = { x = 0, y = 0 },
    atlas = "igtm_consumables",
    cost = 3,
    unlocked = true,
    discovered = false,
    order = 20,
    config = { hand_type = "Full House", mult = 3, chips = 35 },

    loc_vars = function(self, info_queue, card)
        local hand = G.GAME.hands[card.ability.consumeable.hand_type]
        return {
            vars = {
                hand and hand.level or 1,
                localize(card.ability.consumeable.hand_type, "poker_hands"),
                card.ability.consumeable.chips,
                card.ability.consumeable.mult,
            },
        }
    end,

    can_use = function(self, card)
        return true
    end,

    use = function(self, card, area, copier)
        local hand_type = card.ability.consumeable.hand_type
        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.4,
            func = function()
                play_sound("tarot1")
                card:juice_up(0.3, 0.5)
                return true
            end,
        }))
        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.2,
            func = function()
                local hand = G.GAME.hands[hand_type]
                hand.level = hand.level + 1
                hand.mult = hand.mult + card.ability.consumeable.mult
                hand.chips = hand.chips + card.ability.consumeable.chips
                G.GAME.hands[hand_type] = hand
                update_hand_text({ sound = "button", volume = 0.7, pitch = 0.8, delay = 0.3 }, {
                    handname = localize(hand_type, "poker_hands"),
                    chips = hand.chips,
                    mult = hand.mult,
                    level = hand.level,
                })
                return true
            end,
        }))
        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.5,
            func = function()
                card_eval_status_text(card, "extra", nil, nil, nil, {
                    message = localize("k_level_up_ex"),
                    colour = G.C.GREEN,
                })
                return true
            end,
        }))
    end,
}


-- ===========================================================================
--  OURANOS - a new planet of our own.  Levels Two Pair at +2 Mult and
--  +30 Chips per level.  The original Uranus is untouched.
-- ===========================================================================

SMODS.Consumable {
    key = "ouranos",
    name = "Ouranos",
    set = "Planet",
    pos = { x = 3, y = 0 },
    atlas = "igtm_consumables",
    cost = 3,
    unlocked = true,
    discovered = false,
    order = 21,
    config = { hand_type = "Two Pair", mult = 2, chips = 30 },

    loc_vars = function(self, info_queue, card)
        local hand = G.GAME.hands[card.ability.consumeable.hand_type]
        return {
            vars = {
                hand and hand.level or 1,
                localize(card.ability.consumeable.hand_type, "poker_hands"),
                card.ability.consumeable.chips,
                card.ability.consumeable.mult,
            },
        }
    end,

    can_use = function(self, card)
        return true
    end,

    use = function(self, card, area, copier)
        local hand_type = card.ability.consumeable.hand_type
        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.4,
            func = function()
                play_sound("tarot1")
                card:juice_up(0.3, 0.5)
                return true
            end,
        }))
        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.2,
            func = function()
                local hand = G.GAME.hands[hand_type]
                hand.level = hand.level + 1
                hand.mult = hand.mult + card.ability.consumeable.mult
                hand.chips = hand.chips + card.ability.consumeable.chips
                G.GAME.hands[hand_type] = hand
                update_hand_text({ sound = "button", volume = 0.7, pitch = 0.8, delay = 0.3 }, {
                    handname = localize(hand_type, "poker_hands"),
                    chips = hand.chips,
                    mult = hand.mult,
                    level = hand.level,
                })
                return true
            end,
        }))
        G.E_MANAGER:add_event(Event({
            trigger = "after",
            delay = 0.5,
            func = function()
                card_eval_status_text(card, "extra", nil, nil, nil, {
                    message = localize("k_level_up_ex"),
                    colour = G.C.GREEN,
                })
                return true
            end,
        }))
    end,
}

-- ===========================================================================
--  CARD ENHANCEMENTS
-- ===========================================================================

-- HOLY - doubles the chip value of the cards on both sides of this card
SMODS.Enhancement {
    key = "holy",
    name = "Holy",
    pos = { x = 0, y = 0 },
    atlas = "igtm_enhancements",
    config = { extra = { multiplier = 2 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.multiplier } }
    end,

    calculate = function(self, card, context)
        if context.before and context.main_eval and not context.blueprint then
            local hand = context.full_hand or {}
            local idx
            for i, c in ipairs(hand) do
                if c == card then idx = i break end
            end
            if not idx then return end

            local neighbours = {}
            if hand[idx - 1] then neighbours[#neighbours + 1] = hand[idx - 1] end
            if hand[idx + 1] then neighbours[#neighbours + 1] = hand[idx + 1] end

            for _, c in ipairs(neighbours) do
                local bonus = math.floor((c.base.nominal or 0) * card.ability.extra.multiplier)
                c.ability.perma_bonus = (c.ability.perma_bonus or 0) + bonus
            end
            if #neighbours > 0 then
                return {
                    extra = { message = localize("k_upgrade_ex"), colour = G.C.CHIPS },
                    card = card,
                }
            end
            return nil, true
        end
    end,
}

-- UNDEAD - if played and scored, X10 Mult and the card is destroyed
SMODS.Enhancement {
    key = "undead",
    name = "Undead",
    pos = { x = 1, y = 0 },
    atlas = "igtm_enhancements",
    config = { extra = { xmult = 10 } },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.xmult } }
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            return {
                x_mult = card.ability.extra.xmult,
                card = card,
            }
        end
        if context.destroying_card and context.destroying_card == card
            and context.cardarea == G.play and not context.blueprint then
            return { remove = true }
        end
    end,
}

-- ===========================================================================
--  TAROT CARDS
-- ===========================================================================

-- CHARON - enhance 1 selected card into an Undead card
SMODS.Consumable {
    key = "charon",
    name = "Charon",
    set = "Tarot",
    pos = { x = 1, y = 0 },
    atlas = "igtm_consumables",
    cost = 3,
    unlocked = true,
    discovered = false,
    order = 30,
    config = { mod_conv = "m_igtm_undead", max_highlighted = 1 },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_igtm_undead
        return {
            vars = {
                card.ability.max_highlighted,
                localize { type = "name_text", set = "Enhanced", key = card.ability.mod_conv },
            },
        }
    end,
}

-- MOUNT OLYMPUS - enhance 1 selected card into a Holy card
SMODS.Consumable {
    key = "mount_olympus",
    name = "Mount Olympus",
    set = "Tarot",
    pos = { x = 2, y = 0 },
    atlas = "igtm_consumables",
    cost = 3,
    unlocked = true,
    discovered = false,
    order = 31,
    config = { mod_conv = "m_igtm_holy", max_highlighted = 1 },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_igtm_holy
        return {
            vars = {
                card.ability.max_highlighted,
                localize { type = "name_text", set = "Enhanced", key = card.ability.mod_conv },
            },
        }
    end,
}

-- ===========================================================================
--  DECKS
-- ===========================================================================

-- THE GODS DECK - locked until one It's Greek To Me joker is discovered;
--                 starts with 1 random It's Greek To Me joker.
SMODS.Back {
    key = "gods_deck",
    name = "The Gods Deck",
    atlas = "igtm_decks",
    pos = { x = 0, y = 0 },
    unlocked = false,
    discovered = true,
    config = {},

    loc_txt = {
        name = "The Gods Deck",
        text = {
            "Start with 1 random {C:attention}It's Greek To Me{} Joker",
            "{C:inactive}(Unlocks when you discover one of its Jokers)",
        },
    },

    check_for_unlock = function(self, args)
        if args and args.type == "discover_amount" and G.P_CENTER_POOLS then
            for _, v in ipairs(G.P_CENTER_POOLS["Joker"] or {}) do
                if v.discovered and v.mod and v.mod.id == "its_greek_to_me" then
                    return true
                end
            end
        end
        return false
    end,

    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                local pool = {}
                for _, v in ipairs(G.P_CENTER_POOLS["Joker"] or {}) do
                    if v.mod and v.mod.id == "its_greek_to_me" then
                        pool[#pool + 1] = v
                    end
                end
                if #pool > 0 then
                    local pick = pseudorandom_element(pool, pseudoseed("igtm_gods_deck"))
                    local card = SMODS.add_card({ key = pick.key, area = G.jokers })
                    if card then card:start_materialize() end
                end
                return true
            end,
        }))
    end,
}

-- ===========================================================================
--  ENHANCEMENT WATERMARKS
--  The star (Holy) and the skull (Undead) from the enhancement cards, drawn
--  see-through over the face of any card that carries that enhancement.
--  They sit above the card front (order 25) and below seals (30) and stickers.
-- ===========================================================================

SMODS.DrawStep {
    key = "igtm_enhancement_watermark",
    order = 25,
    func = function(self, layer)
        if not self.children or not self.children.center then return end
        local pos
        if SMODS.has_enhancement(self, "m_igtm_holy") then
            pos = { x = 0, y = 0 }
        elseif SMODS.has_enhancement(self, "m_igtm_undead") then
            pos = { x = 1, y = 0 }
        end
        if not pos then return end

        local wm = SMODS.create_sprite(self.T.x, self.T.y, self.T.w, self.T.h,
            "igtm_enhancement_wm", pos)
        wm.role.draw_major = self
        wm:draw_shader("dissolve", nil, nil, nil, self.children.center)
    end,
    conditions = { vortex = false, facing = "front" },
}
