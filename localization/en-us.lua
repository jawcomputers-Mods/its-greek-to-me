return {
    descriptions = {
        Joker = {
            j_igtm_zeus = {
                name = "Zeus",
                text = {
                    "Shuffles all {C:attention}Jokers{}",
                    "and gives {X:mult,C:white}X#1#{} Mult",
                },
            },
            j_igtm_hera = {
                name = "Hera",
                text = {
                    "If hand contains a {C:attention}King{} and a {C:attention}Queen{},",
                    "gives {X:mult,C:white}X#1#{} Mult",
                    "If hand contains a {C:attention}Queen{} and a {C:attention}Jack{}",
                    "but no {C:attention}King{}, {C:red}destroy{} this Joker",
                },
            },
            j_igtm_poseidon = {
                name = "Poseidon",
                text = {
                    "{C:hearts}Red{} cards give {C:mult}+#1#{} Mult",
                },
            },
            j_igtm_demeter = {
                name = "Demeter",
                text = {
                    "Raise one random played card's",
                    "{C:attention}rank{} by 1",
                    "If this creates an {C:attention}Ace{}, give {C:money}$#1#{}",
                },
            },
            j_igtm_apollo = {
                name = "Apollo",
                text = {
                    "Gives {X:chips,C:white}X#1#{} Chips",
                },
            },
            j_igtm_artemis = {
                name = "Artemis",
                text = {
                    "Draw {C:attention}#1#{} extra cards when hand is played",
                    "If either card is a {C:attention}2{}, destroy both",
                    "and give {C:money}$#2#{}",
                },
            },
            j_igtm_ares = {
                name = "Ares",
                text = {
                    "All cards held in hand gain",
                    "{C:chips}+#1#{} Chips and {C:mult}+#2#{} Mult",
                    "{C:inactive}(permanently)",
                },
            },
            j_igtm_aphrodite = {
                name = "Aphrodite",
                text = {
                    "{C:hearts}Hearts{} give {X:mult,C:white}X#1#{} Mult",
                    "All other suits give {C:mult}+#2#{} Mult",
                },
            },
            j_igtm_hephaestus = {
                name = "Hephaestus",
                text = {
                    "{C:spades}Spades{} give {X:mult,C:white}X#1#{} Mult",
                    "All other suits give {C:mult}+#2#{} Mult",
                },
            },
            j_igtm_hermes = {
                name = "Hermes",
                text = {
                    "{C:diamonds}Diamonds{} give {X:mult,C:white}X#1#{} Mult",
                    "All other suits give {C:mult}+#2#{} Mult",
                },
            },
            j_igtm_hades = {
                name = "Hades",
                text = {
                    "{C:clubs}Clubs{} give {X:mult,C:white}X#1#{} Mult",
                    "All other suits give {C:mult}+#2#{} Mult",
                },
            },
            j_igtm_dionysus = {
                name = "Dionysus",
                text = {
                    "Gives a random {C:mult}Mult{} between {C:attention}#1#{} and {C:attention}#2#{}",
                    "{C:inactive}(I'm not that drunk!)",
                },
            },
            j_igtm_hestia = {
                name = "Hestia",
                text = {
                    "If hand contains a {C:attention}Pair{},",
                    "all scoring cards gain {C:chips}+#1#{} Chips",
                    "{C:inactive}(permanently)",
                },
            },
            j_igtm_chaos = {
                name = "Chaos",
                text = {
                    "Each hand, one random effect:",
                    "{X:mult,C:white}X#1#{} Mult  |  {X:mult,C:white}X-#2#{} Mult",
                    "Discard a played card  |  {C:money}+$#3#{}  |  {C:money}-$#3#{}",
                    "{C:inactive}Does nothing",
                    "{C:inactive}(The effect is shown for each hand played)",
                },
            },
        },
        Enhanced = {
            m_igtm_holy = {
                name = "Holy",
                text = {
                    "Doubles the {C:chips}Chip{} value of the cards",
                    "on both sides of this card when played",
                },
            },
            m_igtm_undead = {
                name = "Undead",
                text = {
                    "If this card is played and scored,",
                    "{X:mult,C:white}X#1#{} Mult and {C:red}destroy{} this card",
                },
            },
        },
        Tarot = {
            c_igtm_charon = {
                name = "Charon",
                text = {
                    "Enhances {C:attention}#1#{} selected card",
                    "into an {C:attention}#2#{} card",
                },
            },
            c_igtm_mount_olympus = {
                name = "Mount Olympus",
                text = {
                    "Enhances {C:attention}#1#{} selected card",
                    "into a {C:attention}#2#{} card",
                },
            },
        },
        Planet = {
            c_igtm_gaia = {
                name = "Gaia",
                text = {
                    "Levels up {C:attention}#2#{}",
                    "{C:inactive}(Currently {C:attention}Lv.#1#{C:inactive})",
                    "{C:mult}+#4#{} Mult and {C:chips}+#3#{} Chips per level",
                },
            },
            c_igtm_ouranos = {
                name = "Ouranos",
                text = {
                    "Levels up {C:attention}#2#{}",
                    "{C:inactive}(Currently {C:attention}Lv.#1#{C:inactive})",
                    "{C:mult}+#4#{} Mult and {C:chips}+#3#{} Chips per level",
                },
            },
        },
        Back = {
            b_igtm_gods_deck = {
                name = "The Gods Deck",
                text = {
                    "Start with 1 random {C:attention}It's Greek To Me{} Joker",
                    "{C:inactive}(Unlocks when you discover one of its Jokers)",
                },
            },
        },
    },
}
