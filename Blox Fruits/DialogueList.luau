game.ReplicatedStorage:WaitForChild("Controllers")
game.ReplicatedStorage:WaitForChild("Modules")
local v_u_1 = game:GetService("Lighting")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = require(v_u_2.React.Components.PlayerProfile.PromptPlayerLookup)
local v_u_4 = require(game.ReplicatedStorage.Controllers.SubclassController)
local v_u_5 = require(game.ReplicatedStorage.Controllers.UI.SubclassMenu)
local v_u_6 = require(game.ReplicatedStorage.Util.Realm)
local v_u_7 = require(game.ReplicatedStorage.Modules.Asset.DragonNames)
local v_u_8 = require(game.ReplicatedStorage.Modules.Asset.GetDisplayName)
local v_u_9 = require(game.ReplicatedStorage.Modules.Asset.GetFruitName)
local v_u_10 = require(game.ReplicatedStorage.Modules.Util.TextUtil)
local v_u_11 = require(game.ReplicatedStorage.Modules.Flags)
local v_u_12 = require(game.ReplicatedStorage.Modules.Net)
require(game.ReplicatedStorage.Modules.CraftUtil)
v_u_12:RemoteFunction("Craft")
local v_u_13 = require(game.ReplicatedStorage.Quests)
local v_u_14 = require(game.ReplicatedStorage.Util.CameraShaker.Main)
local v_u_15 = require(game.ReplicatedStorage.Util.CameraShaker)
local v_u_16 = game.Players.LocalPlayer
require(game.ReplicatedStorage.BuildInfo)
local v_u_17 = require(game.ReplicatedStorage.Controllers.UI.CraftWindow)
require(game.ReplicatedStorage:WaitForChild("Notification"))
local v_u_18 = v_u_12:RemoteEvent("TouchKitsuneStatue")
local v_u_19 = v_u_12:RemoteFunction("KitsuneStatuePray")
local v_u_20 = v_u_12:RemoteFunction("InteractSubclassQuest")
local v_u_21 = v_u_12:RemoteFunction("StartSubclassQuest")
local v_u_22 = v_u_12:RemoteFunction("InteractDragonQuest")
local v_u_23 = v_u_12:RemoteFunction("Craft")
local v_u_24 = v_u_12:RemoteFunction("EnchantInvoke")
local v_u_25 = v_u_12:RemoteFunction("GetPlayerFlag")
local v_u_26 = {
    ["Explain"] = "18884847573",
    ["Observe"] = "18884849844",
    ["Negative"] = "18884851323",
    ["Positive"] = "18884853165",
    ["Welcome"] = "18893533079",
    ["Bye"] = "18900892919"
}
local v_u_27 = 0
for v28, v29 in pairs(v_u_26) do
    local v30 = Instance.new("Animation")
    v30.Name = "Animation_" .. v28
    v30.AnimationId = "rbxassetid://" .. v29
    v_u_26[v28] = v30
end
local function v_u_34(p_u_31)
    if tick() - v_u_27 >= 0.03333333333333333 then
        v_u_27 = tick()
        task.spawn(function()
            local v32 = _G.dialogueModel
            if v32 then
                if v32:FindFirstChildWhichIsA("Humanoid") then
                    if v32:FindFirstChild("UpperTorso") then
                        local v33 = v32:FindFirstChild("Animation_" .. p_u_31)
                        if not v33 then
                            v33 = v_u_26[p_u_31]
                            if v33 then
                                v33 = v_u_26[p_u_31]:Clone()
                            end
                            if not v33 then
                                return
                            end
                            v33.Parent = v32
                        end
                        v32:FindFirstChildWhichIsA("Humanoid"):LoadAnimation(v33):Play(0.3)
                    end
                else
                    return
                end
            else
                return
            end
        end)
    end
end
function _G.promptCraftAndWaitForGuiToClose(p35, p36, p37)
    v_u_17:Open("NPC", p35, p36, p37)
    game.Players.LocalPlayer.PlayerGui.Craft:GetPropertyChangedSignal("Enabled"):Wait()
end
local function v_u_52(p_u_38)
    local v39 = p_u_38.label
    assert(v39)
    local v40 = p_u_38.list
    assert(v40)
    local v41 = p_u_38.text
    assert(v41)
    local v42 = p_u_38.optionSelected
    assert(v42)
    local v_u_43 = {
        ["currentPageNumber"] = 1,
        ["list"] = p_u_38.list,
        ["pages"] = {}
    }
    local v44 = #p_u_38.list / 2
    local v45 = math.ceil(v44)
    v_u_43.totalPages = #p_u_38.list <= 3 and 1 or v45
    local v_u_46 = 1
    local v47 = {
        ["Text"] = { p_u_38.text(v_u_43, v_u_46) }
    }
    v_u_43.pages[1] = v47
    local v48 = 1
    for v49 = 1, #v_u_43.list do
        local v_u_50 = v_u_43.list[v49]
        v47[("Option%*"):format(v48)] = {
            ["Label"] = p_u_38.label(v_u_43, v_u_50),
            ["JumpTo"] = function()
                return p_u_38.optionSelected(v_u_43, v_u_50)
            end
        }
        v48 = v48 + 1
        if v_u_43.totalPages ~= 1 then
            if v_u_43.list[v49 + 1] and v48 == 3 then
                v_u_46 = v_u_46 + 1
                local v_u_51 = {
                    ["Text"] = { "..." }
                }
                v47[("Option%*"):format(v48)] = {
                    ["Label"] = "Next",
                    ["JumpTo"] = function()
                        v_u_43.currentPageNumber = v_u_46
                        v_u_51.Text = { p_u_38.text(v_u_43) }
                        return v_u_51
                    end
                }
                v_u_43.pages[v_u_46] = v_u_51
                v47 = v_u_51
                v48 = 1
            elseif not v_u_43.list[v49 + 1] then
                v47[("Option%*"):format(v48)] = {
                    ["Label"] = "Back",
                    ["JumpTo"] = function()
                        v_u_43.currentPageNumber = 1
                        return v_u_43.pages[1]
                    end
                }
            end
        end
    end
    return v_u_43
end
local function v_u_56(p53, p54)
    local v55 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", p53, p54)
    if v55 == 0 then
        v_u_34("Positive")
        return {
            ["Text"] = { "[Quest accepted.]" }
        }
    elseif v55 == 1 then
        v_u_34("Negative")
        return {
            ["Text"] = { "[An error has occurred.]" }
        }
    elseif v55 == 2 then
        v_u_34("Explain")
        return {
            ["Text"] = { "[You already completed this quest.]" }
        }
    else
        v_u_34("Negative")
        return {
            ["Text"] = { "[You must be Level " .. v55 .. " to accept this quest.]" }
        }
    end
end
local v_u_57 = require(game.ReplicatedStorage.ShopService)
local v_u_58 = v_u_34
local function v_u_68(p59)
    local v60 = ""
    local v61 = ""
    local v62 = ""
    local v63
    if p59.Fragments then
        v63 = ("<Color=Purple>\198\146%*<Color=/>"):format((v_u_10.commaValue(p59.Fragments)))
        v60 = ("%*\n- %*\n"):format(v60, v63)
    else
        v63 = ""
    end
    if p59.Beli then
        v62 = ("<Color=Green>$%*<Color=/>"):format((v_u_10.commaValue(p59.Beli)))
        v60 = ("%*\n- %*\n"):format(v60, v62)
    end
    if p59.EtcItems then
        for _, v64 in pairs(p59.EtcItems) do
            local v65 = v64.Name
            local v66 = #v64.Name
            local v67 = string.sub(v65, v66)
            v61 = v61 .. ("- <Color=Yellow>%* %*%*<Color=/>\n"):format(v64.Amount, v64.Name, v64.Amount > 1 and v67 ~= "s" and "s" or "")
        end
        v60 = ("%*\n%*"):format(v60, v61)
    end
    return {
        ["Description"] = v60,
        ["Materials"] = v61,
        ["Fragments"] = v63,
        ["Beli"] = v62
    }
end
local function v_u_96(_, p69)
    local v_u_70 = nil
    local function v_u_90(p_u_71, p72)
        local v_u_73 = v_u_9(p_u_71)
        if not v_u_70.IsFruitAccessible then
            local v74 = {
                ["Text"] = { (("[Purchase or equip <Color=Yellow><%*><Color=/> to buy upgrades for it.]"):format(v_u_73)) },
                ["Option1"] = {
                    ["Label"] = "Purchase",
                    ["JumpTo"] = function()
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("buyRobuxShop", (("Permanent %*"):format(p_u_71)))
                        return {
                            ["Text"] = { "..." }
                        }
                    end
                }
            }
            return v74
        end
        if v_u_70.Mastery.Current < v_u_70.Mastery.Min then
            return {
                ["Text"] = { (("Your connection to the <Color=Yellow><%*><Color=/> fruit is still weak. Strengthen it by reaching <Color=Red>%* Mastery<Color=/>, and the path forward will reveal itself."):format(v_u_73, v_u_70.Mastery.Min)) }
            }
        end
        local v_u_75 = nil
        local v_u_78 = v_u_52({
            ["list"] = v_u_70.Accessories,
            ["label"] = function(_, p76)
                return p76.DisplayName
            end,
            ["text"] = function(_)
                if v_u_70.Description then
                    return v_u_70.Description
                else
                    return ("The power of your <Color=Yellow><%*><Color=/> fruit is incomplete. Shall I unlock it for you?"):format(v_u_73)
                end
            end,
            ["optionSelected"] = function(_, p77)
                return v_u_75(p77)
            end
        })
        v_u_75 = function(p_u_79)
            local v80 = {
                ["Fruit"] = p_u_71,
                ["Context"] = "GetAccessoriesForFruit"
            }
            v_u_70 = v_u_12:RemoteFunction("FruitCustomizerRF"):InvokeServer(v80)
            if not v_u_70 then
                return {
                    ["Text"] = { "..." }
                }
            end
            for _, v81 in pairs(v_u_70.Accessories) do
                if v81.StorageName == p_u_79.StorageName then
                    p_u_79 = v81
                    break
                end
            end
            local v_u_82 = {
                ["Unlock"] = {
                    ["StorageName"] = p_u_79.StorageName,
                    ["Type"] = "FruitAccessory",
                    ["Context"] = "Purchase"
                },
                ["Enable"] = {
                    ["StorageName"] = p_u_79.StorageName,
                    ["Type"] = "FruitAccessory",
                    ["Equip"] = true,
                    ["Context"] = "Equip"
                },
                ["Disable"] = {
                    ["StorageName"] = p_u_79.StorageName,
                    ["Type"] = "FruitAccessory",
                    ["Equip"] = false,
                    ["Context"] = "Equip"
                }
            }
            local v83, v_u_84
            if p_u_79.IsAccessoryEquipped then
                v83 = "<Color=Green>enabled<Color=/>"
                v_u_84 = "Disable"
            elseif p_u_79.IsAccessoryOwned then
                v83 = "<Color=Red>disabled<Color=/>"
                v_u_84 = "Enable"
            else
                v83 = "locked"
                v_u_84 = "Unlock"
            end
            local v85 = ("%* is currently %*.\nThis upgrade "):format(p_u_79.DisplayName, v83) .. p_u_79.Description
            if v_u_84 == "Unlock" then
                local v86 = v85 .. "\nI can unlock it for the cost of "
                if p_u_79.Requirements.Fragments then
                    v86 = v86 .. ("<Color=Purple>\198\146%*<Color=/>"):format((v_u_10.commaValue(p_u_79.Requirements.Fragments)))
                end
                if p_u_79.Requirements.Beli then
                    v86 = v86 .. ("<Color=Green>$%*<Color=/>"):format((v_u_10.commaValue(p_u_79.Requirements.Beli)))
                end
                if p_u_79.Requirements.EtcItems then
                    local v87 = ""
                    for _, v88 in pairs(p_u_79.Requirements.EtcItems) do
                        v87 = v87 .. (" <Color=Yellow>%* %*%*<Color=/>"):format(v88.Amount, v88.Name, v88.Amount > 1 and "s" or "")
                    end
                    v86 = v86 .. (" and%*"):format(v87)
                end
                v85 = v86 .. "."
            end
            return {
                ["Text"] = { v85 },
                ["Option2"] = {
                    ["Label"] = "Back",
                    ["JumpTo"] = function()
                        return v_u_90(p_u_71, v_u_78.currentPageNumber)
                    end
                },
                ["Option1"] = {
                    ["Label"] = v_u_84,
                    ["JumpTo"] = function()
                        local _, v89 = v_u_12:RemoteFunction("FruitCustomizerRF"):InvokeServer(v_u_82[v_u_84])
                        return v89 and {
                            ["Text"] = { v89 }
                        } or v_u_75(p_u_79)
                    end
                }
            }
        end
        return v_u_78.pages[p72 or 1]
    end
    local v91 = v_u_90
    local v92 = 0
    local v93 = nil
    for _, v94 in pairs(p69) do
        local v95 = v_u_12:RemoteFunction("FruitCustomizerRF"):InvokeServer({
            ["Fruit"] = v94,
            ["Context"] = "GetAccessoriesForFruit"
        })
        if v95 and v95.IsFruitAccessible then
            v92 = v92 + 1
            if v95.IsFruitEquipped then
                v_u_70 = v95
                v93 = v94
            end
        end
    end
    return not v93 and (v92 == 2 and {
        ["Text"] = { "Greetings, traveler. I see you are not bonded with the power of the <Color=Yellow><Dragon><Color=/> fruit. Only those who wield its might can proceed..." }
    } or {
        ["Text"] = { "Greetings, traveler. I see you are not bonded with the power of the <Color=Yellow><Dragon><Color=/> fruit. Only those who wield its might can proceed..." },
        ["Option1"] = {
            ["Label"] = "Purchase",
            ["JumpTo"] = function()
                game.ReplicatedStorage.Remotes.CommF_:InvokeServer("buyRobuxShop", "Permanent Dragon-Dragon")
                return {
                    ["Text"] = { "..." }
                }
            end
        }
    }) or v91(v93)
end
local function v_u_117(p_u_97, p98)
    local v_u_99 = p98 or {}
    local v_u_100 = "" .. p_u_97
    local v_u_101 = v_u_99.NPCName
    if v_u_99.NoReturn then
        v_u_100 = nil
    end
    local v_u_102 = v_u_13[p_u_97]
    return {
        ["Title"] = "Quest",
        ["InternalQuestName"] = v_u_100,
        ["Get"] = function(p_u_103)
            local v104 = {
                ["Text"] = { v_u_99.TextOverride or "Please select a quest." }
            }
            for v_u_105, v106 in next, v_u_102 do
                local v107 = "Level Required: " .. v106.LevelReq .. "\nDescription: "
                local v108 = v106.Task
                for v109, v110 in next, v108 do
                    local v111 = v110 > 1 and "s" or ""
                    v107 = v107 .. "Defeat " .. (v110 == 1 and "" or v110) .. " " .. v109 .. v111 .. (v110 < #v108 and "\n" or "")
                end
                local v112 = "\n\nReward:\n"
                if v106.Reward.Beli then
                    v112 = v112 .. "<Color=Green>$" .. v_u_10.commaValue(v106.Reward.Beli) .. "<Color=/>\n"
                end
                if v106.Reward.Exp then
                    v112 = v112 .. "<Color=Yellow>" .. v_u_10.commaValue(v106.Reward.Exp) .. " Exp.<Color=/>"
                end
                v104["Option" .. v_u_105] = {
                    ["Label"] = v106.Name,
                    ["Text"] = { v107 .. v112 },
                    ["Option1"] = {
                        ["Label"] = "Confirm",
                        ["JumpTo"] = function()
                            return v_u_56(p_u_97, v_u_105)
                        end
                    }
                }
                if not v_u_99.NoReturn then
                    v104["Option" .. v_u_105].Option2 = {
                        ["Label"] = "Return",
                        ["JumpTo"] = function()
                            return p_u_103:Get()
                        end
                    }
                end
            end
            if v_u_100 then
                task.spawn(function()
                    local v113 = require(game.ReplicatedStorage.GuideModule).Data
                    local v114 = false
                    if v113.LastMeters <= 10 and v113.LastClosestNPC ~= nil then
                        local v115 = v113.LastClosestNPC
                        v114 = typeof(v115) == "string" and v113.LastClosestNPC == v_u_101 and true or v114
                    end
                    local v116 = {
                        ["Context"] = "SpokeToNPC",
                        ["InternalName"] = v_u_100,
                        ["CompassTargetTracked"] = v114
                    }
                    v_u_12:RemoteEvent("RobloxAnalytics"):FireServer(v116)
                end)
            end
            return v104
        end
    }
end
while not v_u_57:GetIfInitialized() do
    task.wait()
end
local function v_u_119()
    local v118 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("SetSpawnPoint")
    if v118 == 0 then
        v_u_58("Negative")
        return {
            ["Text"] = { "[<Color=Red>Only Pirates can set Spawn Points!<Color=/>]" }
        }
    elseif v118 == -1 then
        v_u_58("Negative")
        return {
            ["Text"] = { "[<Color=Red>Failed to set Spawn Point.<Color=/>]" }
        }
    else
        v_u_58("Positive")
        return {
            ["Text"] = { "[<Color=Blue>Home Point<Color=/> set.]" }
        }
    end
end
local function v_u_120()
    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "SickMan") ~= 0 then
        return {
            ["Text"] = { "I\'m so thirsty..." }
        }
    end
    v_u_58("Explain")
    return {
        ["Text"] = { "Thank you so much! Please meet up with my son, I\'m sure he will reward you." }
    }
end
local function v_u_122()
    local v121 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ProQuestProgress", "RichSon")
    if v121 == 0 then
        v_u_58("Positive")
        return {
            ["Text"] = { "Thanks for helping my father, but a mob leader has stolen all my money! Please find and take him down as soon as possible so I can reward you..." }
        }
    elseif v121 == 1 then
        v_u_58("Positive")
        return {
            ["Text"] = { "Thank you for getting my money back, you can keep this ancient relic as your reward." }
        }
    else
        v_u_58("Negative")
        return {
            ["Text"] = { "Get lost." }
        }
    end
end
local function v_u_124()
    local v123 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Detective")
    if v123 == 0 then
        v_u_58("Explain")
        return {
            ["Text"] = { "<AnimateYield=1>DON SWAN HAS ESCAPED!", "We need help tracking him down before he takes over the world!", "My latest intel says he is hiding out with the <Color=Blue>Ice Admiral<Color=/> at the <Color=Blue>Frozen Village<Color=/>. Take this key and track him down!" }
        }
    elseif v123 == 1 then
        v_u_58("Explain")
        return {
            ["Text"] = { "Have you found the <Color=Blue>Ice Admiral<Color=/> at the <Color=Blue>Frozen Village<Color=/> yet? Get the information!" }
        }
    elseif v123 == 2 then
        v_u_58("Explain")
        return {
            ["Text"] = { "Oh... Interesting. He thinks Swan is in the <Color=Blue>Second Sea<Color=/> .", "I have a captain who can take you there. He will meet you at the <Color=Blue>Middle Town<Color=/> . Good luck!" }
        }
    else
        v_u_58("Explain")
        return {
            ["Text"] = { "You must be Level 700 to speak to me." }
        }
    end
end
local function v_u_127()
    local v125 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Check")
    if v125 ~= 0 then
        return v125 == 1 and {
            ["Text"] = { "Hi. This is a mental image of myself. I\'m currently sealed in the third sea." }
        } or {
            ["Text"] = { "I\'m busy right now. Come back when you\'ve reached Level 1,500 and defeated Don Swan!" }
        }
    end
    local v126 = {
        ["Text"] = { "I\'m sad :(." },
        ["Option1"] = {
            ["Label"] = "Why admin?",
            ["Text"] = { "Can you go disrespect rip_indra for me? I need him to pop his rune so we can finish Update 15!" },
            ["Option1"] = {
                ["Label"] = "Of course, admin",
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Begin")) }
                    }
                end
            }
        }
    }
    return v126
end
local function v_u_129()
    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("DressrosaQuestProgress", "Dressrosa") == 0 then
        local v128 = {
            ["Text"] = { "I can take you to the second sea. Would you like to go?" },
            ["Option1"] = {
                ["Label"] = "Yes",
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelDressrosa")) }
                    }
                end
            }
        }
        return v128
    else
        v_u_58("Negative")
        return {
            ["Text"] = { "Keep it moving." }
        }
    end
end
local function v_u_131()
    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ZQuestProgress", "Zou") == 0 then
        local v130 = {
            ["Text"] = { "I can take you to the third sea. Would you like to go?" },
            ["Option1"] = {
                ["Label"] = "Yes",
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelZou")) }
                    }
                end
            }
        }
        return v130
    else
        v_u_58("Negative")
        return {
            ["Text"] = { "Keep it moving." }
        }
    end
end
local function v_u_133()
    v_u_58("Explain")
    local v132 = {
        ["Text"] = { "I can take you back to the main world. Would you like to go?" },
        ["Option1"] = {
            ["Label"] = "Yes",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                return {
                    ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelMain")) }
                }
            end
        }
    }
    return v132
end
local function v_u_136()
    local v134 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BartiloQuestProgress", "Bartilo")
    v_u_58("Explain")
    if v134 ~= 0 then
        return v134 == 1 and {
            ["Text"] = { "Great work! Now for their leader. Find and defeat Jeremy, the Spring-Spring user!" }
        } or (v134 == 2 and {
            ["Text"] = { "The tournament is back to normal! Go now, free the imprisoned gladiators who are jailed beneath the stadium." }
        } or (v134 == 3 and {
            ["Text"] = { "That\'s it! Thank you for your help." }
        } or {
            ["Text"] = { "THE COLOSSEUM IS IN PERIL!" }
        }))
    end
    local v135 = {
        ["Text"] = { "Thank God you are here! The Swan Pirates are raiding the towns to prevent any new fighters from entering the tournament.", "Will you help defeat 50 of the Swan Pirates?" },
        ["Option1"] = {
            ["Label"] = "Yes",
            ["Text"] = { "" },
            ["JumpTo"] = v_u_117("BartiloQuest", {
                ["NoReturn"] = true
            }).Get
        }
    }
    return v135
end
local function v_u_139()
    local v137 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CitizenQuestProgress", "Citizen")
    v_u_58("Explain")
    if v137 ~= 0 then
        return v137 == 1 and {
            ["Text"] = { "Thank you so much! Now, please defeat their leader to stop them from coming back. Find and defeat Captain Elephant!" }
        } or (v137 == 2 and {
            ["Text"] = { "The town is now safer. I heard their leader left a treasure hidden in this island. You can keep the reward if you manage to find it." }
        } or (v137 == 3 and {
            ["Text"] = { "Thanks. Enjoy your reward! Let me know if you ever need help with anything, I\'m a known chef around this area." }
        } or (v137 == 4 and {
            ["Text"] = { "So you need help preparing these 3 fruits? Alright, here you go." }
        } or {
            ["Text"] = { "The town is being attacked!" }
        })))
    end
    local v138 = {
        ["Text"] = { "The Forest Pirates are destroying the town! Please help us!", "Will you help defeat 50 of them?" },
        ["Option1"] = {
            ["Label"] = "Yes",
            ["Text"] = { "" },
            ["JumpTo"] = v_u_117("CitizenQuest", {
                ["NoReturn"] = true
            }).Get
        }
    }
    return v138
end
local function v_u_143()
    local v140 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Manager", "1")
    if v140 == 0 then
        local v142 = {
            ["Text"] = { "What\'s up, warrior?", "Do you wish to hear where <Color=Red>he<Color=/> was last seen?" },
            ["Option1"] = {
                ["Label"] = "Yeah",
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    local v141 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Manager", "2")
                    v_u_58("Explain")
                    return {
                        ["Text"] = { v141 }
                    }
                end
            }
        }
        return v142
    elseif v140 == -1 then
        v_u_58("Negative")
        return {
            ["Text"] = { "Are you new to this island?" }
        }
    else
        v_u_58("Negative")
        return {
            ["Text"] = { "It\'s still too early for you to be here." }
        }
    end
end
local function v_u_146()
    local v144 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("MysteriousMan", "1")
    if v144 == 0 then
        v_u_58("Explain")
        local v145 = {
            ["Text"] = { "Hello, fellow swordsman. It appears you\'ve mastered all the legendary swords.", "Do you wish to learn the true triple katana style for <Color=Green>$2,000,000<Color=/>?" },
            ["Option1"] = {
                ["Label"] = "Pay",
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("MysteriousMan", "2")) }
                    }
                end
            }
        }
        return v145
    else
        if v144 == -1 then
            return {
                ["Text"] = { "[You already own this item.]" }
            }
        end
        v_u_58("Negative")
        return {
            ["Text"] = { "Go away." }
        }
    end
end
local function v_u_148()
    local v147 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Butler")
    v_u_58("Explain")
    return v147 and {
        ["Text"] = v147
    } or {
        ["Text"] = { "..." }
    }
end
local function v_u_150()
    local v149 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Customer")
    v_u_58("Explain")
    return v149 and {
        ["Text"] = v149
    } or {
        ["Text"] = { "..." }
    }
end
local function v_u_154()
    local v153 = {
        ["Text"] = { "I guess I could spare some of my time and intellect to help you out... What do you want me to analyze?" },
        ["Option1"] = {
            ["Label"] = "Stats",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                local v151 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Nerd")
                if v151 then
                    v_u_58("Explain")
                    return {
                        ["Text"] = { v151 }
                    }
                else
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "You aren\'t wearing any accessories. Stop wasting my time!" }
                    }
                end
            end
        },
        ["Option2"] = {
            ["Label"] = "Profiles",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                local v152 = v_u_3()
                repeat
                    task.wait()
                until v152._Destroyed == true
                return {
                    ["Text"] = { "..." }
                }
            end
        }
    }
    return v153
end
local function v_u_158()
    local v155 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "1")
    if v155 == -2 then
        return {
            ["Text"] = { "Thanks for the money." }
        }
    elseif v155 == -1 then
        v_u_58("Negative")
        return {
            ["Text"] = { "You\'re still lacking <Color=Green>$500,000<Color=/> money." }
        }
    elseif v155 == 0 then
        v_u_58("Explain")
        local v156 = {
            ["Text"] = { "It appears you haven\'t unlocked your maximum potential yet.", "If you\'re seeking more power, I need you to bring me 3 different flowers spread across the entire map." },
            ["Option1"] = {
                ["Label"] = "I\'ll do it.",
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "2")) }
                    }
                end
            }
        }
        return v156
    elseif v155 == 1 then
        return {
            ["Text"] = { "Have you found them yet? Come back when you have the 3 flowers." }
        }
    elseif v155 == 2 then
        v_u_58("Explain")
        local v157 = {
            ["Text"] = { "Good job. Now I can make the potion, but it\'s not going to be free! Pay me <Color=Green>$500,000<Color=/> to proceed." },
            ["Option1"] = {
                ["Label"] = "Pay",
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Alchemist", "3")) }
                    }
                end
            }
        }
        return v157
    elseif v155 == 5 then
        v_u_58("Negative")
        return {
            ["Text"] = { "What are you?" }
        }
    else
        v_u_58("Negative")
        return {
            ["Text"] = { "I don\'t think you\'re ready yet." }
        }
    end
end
local function v_u_164()
    local v159 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "1")
    if v159 == -2 then
        return {
            ["Text"] = { "Friend." }
        }
    elseif v159 == -1 then
        v_u_58("Negative")
        return {
            ["Text"] = { "You\'re still lacking <Color=Green>$2,000,000<Color=/> money." }
        }
    elseif v159 == 0 then
        local v160 = {
            ["Text"] = { "Let\'s begin." }
        }
        local v161 = {
            ["Label"] = "What?",
            ["Text"] = { "I am arowe, a son of rip_indra. I train those less fortunate than I to channel their hidden strengths." }
        }
        local v162 = {
            ["Label"] = "Hidden strengths?",
            ["Text"] = { "Yes, child. I know this must be confusing for you, but I have been sent here by the God\'s to teach those who seek my wisdom in order to make their race abilities stronger." },
            ["Option1"] = {
                ["Label"] = "I\'m interested",
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "2")) }
                    }
                end
            }
        }
        v161.Option1 = v162
        v160.Option1 = v161
        return v160
    elseif v159 == 1 then
        return {
            ["Text"] = { game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "info") }
        }
    elseif v159 == 2 then
        v_u_58("Explain")
        local v163 = {
            ["Text"] = { "Well done. I, like many gods before me, have used this gift of mine to teach others. Of course though... I charge a cheap price for my craft. <Color=Green>$2,000,000<Color=/> should do it." },
            ["Option1"] = {
                ["Label"] = "Pay",
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Wenlocktoad", "3")) }
                    }
                end
            }
        }
        return v163
    elseif v159 == 5 then
        v_u_58("Negative")
        return {
            ["Text"] = { "What are you?" }
        }
    else
        v_u_58("Negative")
        return {
            ["Text"] = { "Come back when you\'re prepared enough." }
        }
    end
end
local function v_u_170()
    local v165 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "1")
    if v165 then
        if v165 == 1 then
            local v167 = {
                ["Text"] = { "It seems you already know this style. Would you like to start using it again?" },
                ["Option1"] = {
                    ["Label"] = "Learn",
                    ["Text"] = { "" },
                    ["JumpTo"] = function()
                        local v166 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
                        if v166 == 1 then
                            v_u_58("Positive")
                            return {
                                ["Text"] = { "[Dragon Breath learned.]" }
                            }
                        end
                        if v166 == 0 then
                            v_u_58("Negative")
                            return {
                                ["Text"] = { "[Not enough fragments.]" }
                            }
                        end
                        if v166 ~= 2 then
                            return {
                                ["Text"] = { "..." }
                            }
                        end
                        v_u_58("Explain")
                        return {
                            ["Text"] = { "[You already know this fighting style.]" }
                        }
                    end
                }
            }
            return v167
        else
            local v169 = {
                ["Text"] = { "I\'d be willing to teach you the Dragon Breath fighting style for <Color=Purple>\198\1461,500<Color=/>, interested?" },
                ["Option1"] = {
                    ["Label"] = "Trade",
                    ["Text"] = { "" },
                    ["JumpTo"] = function()
                        local v168 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
                        if v168 == 1 then
                            v_u_58("Positive")
                            return {
                                ["Text"] = { "[Trade completed.]" }
                            }
                        end
                        if v168 == 0 then
                            v_u_58("Negative")
                            return {
                                ["Text"] = { "[Not enough fragments.]" }
                            }
                        end
                        if v168 ~= 2 then
                            return {
                                ["Text"] = { "..." }
                            }
                        end
                        v_u_58("Explain")
                        return {
                            ["Text"] = { "[You already own this item.]" }
                        }
                    end
                }
            }
            return v169
        end
    else
        v_u_58("Negative")
        return {
            ["Text"] = { "Go away." }
        }
    end
end
local function v_u_174()
    local v171 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "Ship", "1")
    if v171 then
        if v171 == 1 then
            v_u_58("Explain")
            return {
                ["Text"] = { "You already took my ship!" }
            }
        else
            local v173 = {
                ["Text"] = { "Dang, you\'re rich! Would you be willing take one of my best ships at the cost of <Color=Purple>\198\1461,500<Color=/>?" },
                ["Option1"] = {
                    ["Label"] = "Trade",
                    ["Text"] = { "" },
                    ["JumpTo"] = function()
                        local v172 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "Ship", "2")
                        if v172 == 1 then
                            v_u_58("Positive")
                            return {
                                ["Text"] = { "[Trade completed.]" }
                            }
                        end
                        if v172 == 0 then
                            v_u_58("Negative")
                            return {
                                ["Text"] = { "[Not enough fragments.]" }
                            }
                        end
                        if v172 ~= 2 then
                            return {
                                ["Text"] = { "..." }
                            }
                        end
                        v_u_58("Explain")
                        return {
                            ["Text"] = { "[You already own this item.]" }
                        }
                    end
                }
            }
            return v173
        end
    else
        v_u_58("Negative")
        return {
            ["Text"] = { "I\'m busy!" }
        }
    end
end
local function v_u_178()
    local v175 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Awakener", "Check")
    if v175 == 0 then
        return {
            ["Text"] = { "[You cannot talk to this NPC.]" }
        }
    end
    if v175 == 1 then
        v_u_58("Negative")
        return {
            ["Text"] = { "<AnimateStyle=Wiggle><Color=Yellow>Ah. Your current fruit cannot awaken its true potential yet, sorry.<Color=/><AnimateStyle=/>" }
        }
    end
    if not v175 then
        return {
            ["Text"] = { "<AnimateStyle=Wiggle><Color=Yellow>I\'ve already taught you everything I know.<Color=/><AnimateStyle=/>" }
        }
    end
    local v177 = {
        ["Text"] = { "<AnimateStyle=Wiggle><Color=Yellow>Do you wish to awaken your [" .. v175.Key .. "] ability for <Color=/><AnimateStyle=/><Color=Purple>\198\146" .. v175.Cost .. "<Color=/><AnimateStyle=Wiggle><Color=Yellow>?<Color=/><AnimateStyle=/>" },
        ["Option1"] = {
            ["Label"] = "Of course",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                local v176 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Awakener", "Awaken")
                if v176 == 1 then
                    v_u_58("Positive")
                    return {
                        ["Text"] = { "[Ability awakened.]" }
                    }
                end
                if v176 ~= 0 then
                    return {
                        ["Text"] = { "..." }
                    }
                end
                v_u_58("Negative")
                return {
                    ["Text"] = { "[Not enough fragments.]" }
                }
            end
        }
    }
    return v177
end
local function v_u_180()
    local v179 = game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("TitlesMenu")
    v179.Open:Fire()
    v179.Closed.Event:Wait()
    return {
        ["Text"] = { "..." }
    }
end
local function v_u_182()
    if not game.ReplicatedStorage.Remotes.CommF_:InvokeServer("AwakeningChanger", "Check") then
        v_u_58("Negative")
        return {
            ["Text"] = { "Come back to me when you awaken your fruit." }
        }
    end
    local v181 = game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Main").AwakeningToggler
    v181.Visible = true
    v181:GetPropertyChangedSignal("Visible"):Wait()
    return {
        ["Text"] = { "..." }
    }
end
local function v_u_189()
    local function v_u_184(p183)
        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ChangeBusoStage", p183)
        return {
            ["Text"] = { "[Visual stage changed.]" }
        }
    end
    local v_u_185 = nil
    local v188 = {
        ["Text"] = { "Select a stage. (1/3)" },
        ["Option1"] = {
            ["Label"] = "Stage 0",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                return v_u_184(0)
            end
        },
        ["Option2"] = {
            ["Label"] = "Stage 1",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                return v_u_184(1)
            end
        },
        ["Option3"] = {
            ["Label"] = "Next",
            ["JumpTo"] = function()
                local v187 = {
                    ["Text"] = { "Select a stage. (2/3)" },
                    ["Option1"] = {
                        ["Label"] = "Stage 2",
                        ["Text"] = { "" },
                        ["JumpTo"] = function()
                            return v_u_184(2)
                        end
                    },
                    ["Option2"] = {
                        ["Label"] = "Stage 3",
                        ["Text"] = { "" },
                        ["JumpTo"] = function()
                            return v_u_184(3)
                        end
                    },
                    ["Option3"] = {
                        ["Label"] = "Next",
                        ["JumpTo"] = function()
                            local v186 = {
                                ["Text"] = { "Select a stage. (3/3)" },
                                ["Option1"] = {
                                    ["Label"] = "Stage 4",
                                    ["Text"] = { "" },
                                    ["JumpTo"] = function()
                                        return v_u_184(4)
                                    end
                                },
                                ["Option2"] = {
                                    ["Label"] = "Stage 5",
                                    ["Text"] = { "" },
                                    ["JumpTo"] = function()
                                        return v_u_184(5)
                                    end
                                },
                                ["Option3"] = {
                                    ["Label"] = "Next",
                                    ["Text"] = { "" },
                                    ["JumpTo"] = function()
                                        return v_u_185
                                    end
                                }
                            }
                            return v186
                        end
                    }
                }
                return v187
            end
        }
    }
    v_u_185 = v188
    return v_u_185
end
local function v_u_211()
    local v_u_190 = nil
    local function v_u_194(p_u_191, p192)
        return {
            ["Text"] = { not p192 and "Would you like to trade a physical fruit for a Special Microchip? <Color=Yellow>Alternatively, you can purchase them for<Color=/> <Color=Green>$100,000<Color=/> <Color=Yellow>every 2 hours.<Color=/>" or ("Would you like to trade a <Color=Green>$1M+<Color=/> physical fruit for a <%s> Special Microchip? <Color=Yellow>Alternatively, you can purchase them for <Color=Purple>\198\1461,000<Color=/> every 2 hours.<Color=/>"):format(p_u_191) },
            ["Option1"] = {
                ["Label"] = "Trade/Buy",
                ["JumpTo"] = function()
                    local v193 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", p_u_191)
                    if v193 == 1 then
                        v_u_58("Explain")
                        return {
                            ["Text"] = { "Thank you. By the way, if you use the <Color=Yellow><" .. p_u_191 .. "><Color=/> fruit to clear this raid, you may find yourself in a mysterious location." }
                        }
                    end
                    if v193 ~= 0 then
                        return typeof(v193) == "string" and {
                            ["Text"] = { v193 }
                        } or {
                            ["Text"] = { "..." }
                        }
                    end
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[You must be Level 1100 to do this.]" }
                    }
                end
            },
            ["Option2"] = {
                ["Label"] = "Back",
                ["JumpTo"] = function()
                    return v_u_190
                end
            }
        }
    end
    local function v_u_205(p_u_195, p_u_196)
        local v197 = require(game.ReplicatedStorage.Raids)
        local v_u_198
        if p_u_195 then
            v_u_198 = v197.advancedRaids
        else
            v_u_198 = v197.raids
        end
        local v199 = #v_u_198 / 2
        local v_u_200 = math.ceil(v199)
        local function v_u_204(p_u_201)
            local v202 = {}
            local v_u_203 = p_u_201 * 2 - 1
            v202.Text = { ("Select a raid theme. (%s/%s)"):format(p_u_201, v_u_200) }
            v202.Option1 = {
                ["Label"] = p_u_195 and not p_u_196[v_u_198[v_u_203]] and "LOCKED" or v_u_198[v_u_203],
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    return p_u_195 and not p_u_196[v_u_198[v_u_203]] and {
                        ["Text"] = { "..." }
                    } or v_u_194(v_u_198[v_u_203], p_u_195)
                end
            }
            if v_u_198[v_u_203 + 1] then
                v202.Option2 = {
                    ["Label"] = p_u_195 and not p_u_196[v_u_198[v_u_203 + 1]] and "LOCKED" or v_u_198[v_u_203 + 1],
                    ["Text"] = { "" },
                    ["JumpTo"] = function()
                        return p_u_195 and not p_u_196[v_u_198[v_u_203 + 1]] and {
                            ["Text"] = { "..." }
                        } or v_u_194(v_u_198[v_u_203 + 1], p_u_195)
                    end
                }
                if v_u_200 > 1 then
                    v202.Option3 = {
                        ["Label"] = "Next",
                        ["JumpTo"] = function()
                            if p_u_201 == v_u_200 then
                                return v_u_190
                            else
                                return v_u_204(p_u_201 + 1)
                            end
                        end
                    }
                    return v202
                end
            elseif v_u_200 > 1 then
                v202.Option2 = {
                    ["Label"] = "Next",
                    ["Text"] = { "" },
                    ["JumpTo"] = function()
                        return v_u_190
                    end
                }
            end
            return v202
        end
        v_u_190 = v_u_204(1)
        return v_u_190
    end
    local v206, v_u_207 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Check")
    if v206 == 0 then
        v_u_58("Negative")
        return {
            ["Text"] = { "[You must be at least Level 1100 to do this.]" }
        }
    end
    if not v206 then
        return {
            ["Text"] = { "..." }
        }
    end
    local v_u_208 = false
    for _, v209 in pairs(v_u_207) do
        if v209 then
            v_u_208 = true
            break
        end
    end
    local v210 = {
        ["Text"] = { "Select a raid type." },
        ["Option1"] = {
            ["Label"] = "Normal",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                return v_u_205()
            end
        },
        ["Option2"] = {
            ["Label"] = v_u_208 and "Advanced" or "LOCKED",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                if v_u_208 then
                    return v_u_205(true, v_u_207)
                end
                v_u_58("Negative")
                return {
                    ["Text"] = { "You have done nothing for us scientists." }
                }
            end
        }
    }
    return v210
end
local function v_u_221()
    local function v_u_215(p_u_212)
        local v214 = {
            ["Text"] = { "Would you like to purchase a <Phoenix> Special Microchip for <Color=Purple>\198\1461,000<Color=/>? You can only do this every 2 hours." },
            ["Option1"] = {
                ["Label"] = "Buy",
                ["JumpTo"] = function()
                    local v213 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", p_u_212)
                    if v213 == 1 then
                        v_u_58("Positive")
                        return {
                            ["Text"] = { "Thank you. You also purchase these microchips from the head scientist." }
                        }
                    end
                    if v213 ~= 0 then
                        return typeof(v213) == "string" and {
                            ["Text"] = { v213 }
                        } or {
                            ["Text"] = { "..." }
                        }
                    end
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[You must be Level 1100 to do this.]" }
                    }
                end
            }
        }
        return v214
    end
    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("SickScientist", "Check") then
        local v217 = {
            ["Text"] = { "I was wounded badly fighting off pirates on this island... please help me." },
            ["Option1"] = {
                ["Label"] = "Attempt to heal",
                ["JumpTo"] = function()
                    local v216 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("SickScientist", "Heal")
                    return v216 == 1 and {
                        ["Text"] = { "<Color=Green>Thank you, I\'m healed!<Color=/> Did you know I\'m a good scientist? Perhaps I can help you further evolve your abilities with that power." },
                        ["Option1"] = {
                            ["Label"] = "Sure",
                            ["Text"] = { "" },
                            ["JumpTo"] = function()
                                return v_u_215("Phoenix")
                            end
                        }
                    } or (typeof(v216) == "string" and {
                        ["Text"] = { v216 }
                    } or {
                        ["Text"] = { "..." }
                    })
                end
            }
        }
        return v217
    end
    local v218, v219 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Check")
    if v218 == 0 then
        v_u_58("Negative")
        return {
            ["Text"] = { "[You must be at least Level 1100 to do this.]" }
        }
    end
    if not v219.Phoenix then
        return {
            ["Text"] = { "..." }
        }
    end
    local v220 = {
        ["Text"] = { "Thanks for your help. Do you need help with anything?" },
        ["Option1"] = {
            ["Label"] = "Yes",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                return v_u_215("Phoenix")
            end
        }
    }
    return v220
end
local function v_u_229()
    local function v_u_225(p_u_222)
        local v224 = {
            ["Text"] = { "Would you like to purchase a <" .. p_u_222 .. "> Special Microchip for <Color=Purple>\198\1461,000<Color=/>? You can only do this every 2 hours." },
            ["Option1"] = {
                ["Label"] = "Buy",
                ["JumpTo"] = function()
                    local v223 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Select", p_u_222)
                    if v223 == 1 then
                        v_u_58("Positive")
                        return {
                            ["Text"] = { "Thank you. You also purchase these microchips from the head scientist." }
                        }
                    end
                    if v223 ~= 0 then
                        return typeof(v223) == "string" and {
                            ["Text"] = { v223 }
                        } or {
                            ["Text"] = { "..." }
                        }
                    end
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[You must be Level 1100 to do this.]" }
                    }
                end
            }
        }
        return v224
    end
    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CakeScientist", "Check") then
        local v_u_226 = game.Players.LocalPlayer.Backpack:FindFirstChild("Red Key") or game.Players.LocalPlayer.Character:FindFirstChild("Red Key")
        if v_u_226 then
            return {
                ["Text"] = { "You\'ve freed me from the Dough King\'s tyranny. Did you know I\'m a good scientist? Perhaps I can help you further evolve your abilities with that power." },
                ["Option1"] = {
                    ["Label"] = "Sure",
                    ["Text"] = { "" },
                    ["JumpTo"] = function()
                        v_u_226:Destroy()
                        return v_u_225("Dough")
                    end
                }
            }
        end
        local v227, v228 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaidsNpc", "Check")
        if v227 == 0 then
            v_u_58("Negative")
            return {
                ["Text"] = { "[You must be at least Level 1100 to do this.]" }
            }
        end
        if v228.Dough then
            return {
                ["Text"] = { "Thanks for your help. Do you need help with anything?" },
                ["Option1"] = {
                    ["Label"] = "Yes",
                    ["Text"] = { "" },
                    ["JumpTo"] = function()
                        return v_u_225("Dough")
                    end
                }
            }
        end
    end
    return {
        ["Text"] = { "..." }
    }
end
local function v_u_236()
    local v230, v231, v_u_232 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "Check", "DLCBoxData")
    if v231 < 50 then
        v_u_58("Negative")
        return {
            ["Text"] = { "<Color=Red>You\'re not ready yet.<Color=/> Come back when you\'re level <Color=Yellow>50<Color=/>." }
        }
    end
    v_u_10.commaValue(v230)
    local v233 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "CheckTime", "DLCBoxData")
    if v233 ~= true then
        return {
            ["Text"] = { v233 }
        }
    end
    local v235 = {
        ["Text"] = { "The higher your level, the more money I\'ll charge you for a Random Fruit.\nYou are level <Color=Yellow>" .. v231 .. "<Color=/>, so the next Fruit you purchase is gonna cost you <Color=Green>$" .. v_u_10.commaValue(v_u_232) .. "<Color=/>." },
        ["Option1"] = {
            ["Label"] = "Understood",
            ["JumpTo"] = function()
                local v234 = require(game.ReplicatedStorage.Controllers.UI.GachaWindow)
                v234:Open("DLCBoxData", {
                    ["Name"] = "$",
                    ["Value"] = v_u_232
                })
                v234:WaitForClose()
                return {
                    ["Text"] = { "..." }
                }
            end
        }
    }
    return v235
end
local function v_u_248()
    local v237 = require(game.ReplicatedStorage.Modules.Gacha.SharedGachaUtil)
    local v_u_238 = v237.getGachaFromBoxName("F2PXmasGacha25")
    local v239 = v237.getGachaFromBoxName("F2PXmasWeek2Gacha25")
    if v239.ENABLED then
        v_u_238 = v239
    end
    local v240, _, _ = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "Check", v_u_238.BOX_NAME)
    local v241 = v_u_10.commaValue(v240)
    if not v_u_238.ENABLED then
        return {
            ["Text"] = { "..." }
        }
    end
    local v_u_242 = require(game.ReplicatedStorage.Controllers.UI.GachaWindow)
    local v243 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "CheckTime", v_u_238.BOX_NAME)
    if v243 ~= true then
        return {
            ["Text"] = { v243 }
        }
    end
    local v244 = v_u_238.ROLL_COST
    assert(v244)
    local v_u_245 = v_u_238.ROLL_COST.Value
    local v_u_246 = v_u_238.ROLL_COST.Name
    return {
        ["Text"] = { string.format("You currently have <Color=Orange>%s %s<Color=/>. A roll currently costs <Color=Orange>%s %s<Color=/>.", v241, v_u_246, tostring(v_u_245), v_u_246) },
        ["Option1"] = {
            ["Label"] = "Understood",
            ["JumpTo"] = function()
                local v247 = {
                    ["Name"] = v_u_246,
                    ["Value"] = v_u_245
                }
                v_u_242:Open(v_u_238.BOX_NAME, v247)
                v_u_242:WaitForClose()
                return {
                    ["Text"] = { "..." }
                }
            end
        }
    }
end
local function v_u_260()
    local v249, _, _ = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "CheckSummer")
    local v250 = v_u_10.commaValue(v249)
    local v251 = require(game.ReplicatedStorage.Modules.Gacha.SharedGachaUtil)
    local v_u_252 = v251.getGachaFromWeekName(v251.getCurrentWeekName())
    if not v_u_252.ENABLED then
        return {
            ["Text"] = { "..." }
        }
    end
    local v_u_253 = require(game.ReplicatedStorage.Controllers.UI.GachaWindow)
    local v254 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "CheckTimeSummer")
    if v254 ~= true then
        return {
            ["Text"] = { v254 }
        }
    end
    local v255 = v_u_252.ROLL_COST
    assert(v255)
    local v_u_256 = v_u_252.ROLL_COST.Value
    local v_u_257 = v_u_252.ROLL_COST.Name
    local v259 = {
        ["Text"] = { string.format("You currently have <Color=Orange>%s %s<Color=/>. A random Summer Fruit currently costs <Color=Orange>%s %s<Color=/>.", v250, v_u_257, v_u_256, v_u_257) },
        ["Option1"] = {
            ["Label"] = "Understood",
            ["JumpTo"] = function()
                local v258 = {
                    ["Name"] = v_u_257,
                    ["Value"] = v_u_256
                }
                v_u_253:Open(v_u_252.BOX_NAME, v258)
                v_u_253:WaitForClose()
                return {
                    ["Text"] = { "..." }
                }
            end
        }
    }
    return v259
end
local function v_u_271(p_u_261)
    local v262, v263 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Candies", "Check")
    if not v262 then
        return {
            ["Text"] = { "..." }
        }
    end
    local v264
    if v262 == 1 then
        v264 = v262 .. " Candy"
    else
        v264 = v262 .. " Candies"
    end
    local v_u_265 = {
        ["Text"] = { "You currently have <Color=Red>" .. v264 .. "<Color=/>." }
    }
    local v266 = v263[p_u_261]
    for v_u_267, v_u_268 in pairs(v266) do
        v_u_265["Option" .. v_u_267] = {
            ["Label"] = v_u_268[1],
            ["JumpTo"] = function()
                local v270 = {
                    ["Text"] = { "Would you like to buy <" .. v_u_268[1] .. "> for <Color=Red>" .. v_u_268[2] .. " Candies<Color=/>?" },
                    ["Option1"] = {
                        ["Label"] = "Buy",
                        ["JumpTo"] = function()
                            local v269 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Candies", "Buy", p_u_261, v_u_267)
                            if v269 == 1 then
                                v_u_58("Positive")
                                return {
                                    ["Text"] = { "[Trade completed.]" }
                                }
                            end
                            if v269 == 2 then
                                v_u_58("Negative")
                                return {
                                    ["Text"] = { "[You don\'t have enough candies.]" }
                                }
                            end
                            if v269 ~= 3 then
                                return v269 and {
                                    ["Text"] = { v269 }
                                } or {
                                    ["Text"] = { "[Error.]" }
                                }
                            end
                            v_u_58("Negative")
                            return {
                                ["Text"] = { "[You already have this item.]" }
                            }
                        end
                    },
                    ["Option2"] = {
                        ["Label"] = "Return",
                        ["JumpTo"] = function()
                            return v_u_265
                        end
                    }
                }
                return v270
            end
        }
    end
    return v_u_265
end
local function v_u_285(p_u_272)
    local v273, v274, v275, v276, v277 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Bones", "Check")
    local v278
    if v273 == 1 then
        v278 = v273 .. " Bone"
    else
        v278 = v273 .. " Bones"
    end
    if v275 <= 0 then
        v_u_58("Negative")
        return {
            ["Text"] = { "You currently have " .. v275 .. " purchases left. Come back in " .. v276 .. " minutes." }
        }
    end
    local v_u_279 = {
        ["Text"] = { "You currently have <Color=Orange>" .. v278 .. "<Color=/>. You can only purchase up to " .. v277 .. " times every 2 hours. You currently have " .. v275 .. " purchase(s) left." }
    }
    local v280 = v274[p_u_272]
    for v_u_281, v_u_282 in pairs(v280) do
        v_u_279["Option" .. v_u_281] = {
            ["Label"] = v_u_282[1],
            ["JumpTo"] = function()
                local v284 = {
                    ["Text"] = { "Would you like to buy <" .. v_u_282[1] .. "> for <Color=Orange>" .. v_u_282[2] .. " Bones<Color=/>?" },
                    ["Option1"] = {
                        ["Label"] = "Buy",
                        ["JumpTo"] = function()
                            local v283 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Bones", "Buy", p_u_272, v_u_281)
                            if v283 == 1 then
                                v_u_58("Positive")
                                return {
                                    ["Text"] = { "[Trade completed.]" }
                                }
                            end
                            if v283 == 2 then
                                v_u_58("Negative")
                                return {
                                    ["Text"] = { "[You don\'t have enough bones.]" }
                                }
                            end
                            if v283 ~= 3 then
                                return v283 and {
                                    ["Text"] = { v283 }
                                } or {
                                    ["Text"] = { "[Error.]" }
                                }
                            end
                            v_u_58("Negative")
                            return {
                                ["Text"] = { "[You already have this item.]" }
                            }
                        end
                    },
                    ["Option2"] = {
                        ["Label"] = "Return",
                        ["JumpTo"] = function()
                            return v_u_279
                        end
                    }
                }
                return v284
            end
        }
    end
    return v_u_279
end
local function v_u_292(p_u_286)
    local v287 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Ectoplasm", "BuyCheck", p_u_286)
    local v288 = ({
        { "Bizarre Revolver", 25 },
        { "Ghoul Mask", 50 },
        { "Midnight Blade", 100 },
        { "Ghoul Race", 100 }
    })[p_u_286]
    if v287 == 3 then
        return {
            ["Text"] = { "It\'s so cold..." }
        }
    end
    if v287 == 2 then
        return {
            ["Text"] = { "Howdy, fellow Ghoul." }
        }
    end
    if v287 == 1 then
        local v289 = {
            ["Text"] = { "Would you like to change your race to Ghoul again?" },
            ["Option1"] = {
                ["Label"] = "Yes",
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Ectoplasm", "Change", 4) == 1 then
                        v_u_58("Positive")
                        return {
                            ["Text"] = { "[Race changed to <Ghoul>.]" }
                        }
                    else
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "You already seem to be a Ghoul..." }
                        }
                    end
                end
            }
        }
        return v289
    end
    if v287 == 0 then
        return {
            ["Text"] = { "Hello again." }
        }
    end
    if not v287 then
        return {
            ["Text"] = { "Sorry, you need <Color=Orange>" .. v288[2] .. " Ectoplasm<Color=/> to make a deal with me." }
        }
    end
    local v291 = {
        ["Text"] = { "Would you like to trade <Color=Orange>" .. v288[2] .. " Ectoplasm<Color=/> for <" .. v288[1] .. ">?" },
        ["Option1"] = {
            ["Label"] = "Trade",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                local v290 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Ectoplasm", "Buy", p_u_286)
                if v290 == 1 then
                    v_u_58("Positive")
                    return {
                        ["Text"] = { "[Trade completed.]" }
                    }
                end
                if v290 ~= 2 then
                    return {
                        ["Text"] = { "..." }
                    }
                end
                v_u_58("Negative")
                return {
                    ["Text"] = { "[You already own this item.]" }
                }
            end
        }
    }
    return v291
end
local function v_u_296()
    local v293 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CyborgTrainer", "Check")
    if v293 == 2 then
        return {
            ["Text"] = { "> Hello, cyborg." }
        }
    end
    if not v293 then
        return {
            ["Text"] = { "..." }
        }
    end
    local v295 = {
        ["Text"] = { "> Would you like to change your race to Cyborg for <Color=Purple>\198\1462,500<Color=/>? This race is specialized in defense and energy." },
        ["Option1"] = {
            ["Label"] = "Accept",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                local v294 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CyborgTrainer", "Buy")
                if v294 == 1 then
                    v_u_58("Positive")
                    return {
                        ["Text"] = { "[Race changed to <Cyborg>.]" }
                    }
                end
                if v294 ~= 2 then
                    return {
                        ["Text"] = { "..." }
                    }
                end
                v_u_58("Negative")
                return {
                    ["Text"] = { "[You don\'t have enough money.]" }
                }
            end
        }
    }
    return v295
end
local function v_u_298()
    local v297 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("HornedMan")
    return typeof(v297) == "string" and {
        ["Text"] = { v297 },
        ["Option1"] = {
            ["Label"] = "Alright",
            ["JumpTo"] = function()
                game.ReplicatedStorage.Remotes.CommF_:InvokeServer("HornedMan", "Bet")
                return {
                    ["Text"] = { "Talk to me again when you\'re done." }
                }
            end
        }
    } or (v297 == 1 and {
        ["Text"] = { "Excellent work. I don\'t have anything for you anymore. Enjoy your reward." }
    } or {
        ["Text"] = { "..." }
    })
end
local function v_u_301()
    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "Microchip", "1") then
        local v300 = {
            ["Text"] = { "want to buy a microchip for <Color=Purple>\198\1461000<Color=/>? just so you know, this will turn out much better for me than it will for you. <AnimateYield=0.5> <Color=Red><AnimateStyle=Wiggle><AnimateStepFrequency=2>no refunds<AnimateStyle=/><AnimateStepFrequency=/><Color=/>!" },
            ["Option1"] = {
                ["Label"] = "Trade",
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    local v299 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "Microchip", "2")
                    if v299 == 1 then
                        v_u_58("Positive")
                        return {
                            ["Text"] = { "[Trade completed.]" }
                        }
                    end
                    if v299 == 0 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[Not enough fragments.]" }
                        }
                    end
                    if v299 ~= 2 then
                        return {
                            ["Text"] = { "..." }
                        }
                    end
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[You already own this item.]" }
                    }
                end
            }
        }
        return v300
    else
        v_u_58("Negative")
        return {
            ["Text"] = { "no fragments? pfft. have you not been taught any manners bro?" }
        }
    end
end
local function v_u_305()
    local v302 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "Slingshot", "1")
    if not v302 then
        v_u_58("Negative")
        return {
            ["Text"] = { "Who are you, weakling?" }
        }
    end
    if v302 == 1 then
        return {
            ["Text"] = { "You already have my slingshot!" }
        }
    end
    local v304 = {
        ["Text"] = { "S-SIR WOULD YOU TAKE MY SLINGSHOT FOR <Color=Purple>\198\1461500<Color=/>?" },
        ["Option1"] = {
            ["Label"] = "Trade",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                local v303 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "Slingshot", "2")
                if v303 == 1 then
                    v_u_58("Positive")
                    return {
                        ["Text"] = { "[Trade completed.]" }
                    }
                end
                if v303 == 0 then
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[Not enough fragments.]" }
                    }
                end
                if v303 ~= 2 then
                    return {
                        ["Text"] = { "..." }
                    }
                end
                v_u_58("Negative")
                return {
                    ["Text"] = { "[You already own this item.]" }
                }
            end
        }
    }
    return v304
end
local function v_u_308()
    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "1") then
        local v307 = {
            ["Text"] = { "hey sir, i will write something for you in JS that rerolls your race to a random one (only works once) if you pay me <Color=Purple>\198\1463000<Color=/>. deal?" },
            ["Option1"] = {
                ["Label"] = "Trade",
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    local v306 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "Reroll", "2")
                    if v306 == 1 then
                        v_u_58("Positive")
                        return {
                            ["Text"] = { "[Trade completed.]" }
                        }
                    end
                    if v306 == 0 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[Not enough fragments.]" }
                        }
                    end
                    if v306 ~= 2 then
                        return {
                            ["Text"] = { "..." }
                        }
                    end
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[You already own this item.]" }
                    }
                end
            }
        }
        return v307
    else
        v_u_58("Negative")
        return {
            ["Text"] = { "I\'m busy right now." }
        }
    end
end
local function v_u_311()
    if not game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "1") then
        return {
            ["Text"] = { "The weather is nice today." }
        }
    end
    local v310 = {
        ["Text"] = { "I can refund your stat points if you hand over <Color=Purple>\198\1462500<Color=/>. Deal?" },
        ["Option1"] = {
            ["Label"] = "Trade",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                local v309 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "Refund", "2")
                if v309 == 1 then
                    v_u_58("Positive")
                    return {
                        ["Text"] = { "[Trade completed.]" }
                    }
                end
                if v309 == 0 then
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[Not enough fragments.]" }
                    }
                end
                if v309 ~= 2 then
                    return {
                        ["Text"] = { "..." }
                    }
                end
                v_u_58("Negative")
                return {
                    ["Text"] = { "[You already own this item.]" }
                }
            end
        }
    }
    return v310
end
local function v_u_314()
    if not game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "MaxMembers", "1") then
        return {
            ["Text"] = { "What\'s up?" }
        }
    end
    local v313 = {
        ["Text"] = { "Hello, fellow crew captain. Would you like to increase the members capacity of your crew by 1 for only <Color=Purple>\198\1462000<Color=/>?" },
        ["Option1"] = {
            ["Label"] = "Trade",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                local v312 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "MaxMembers", "2")
                if v312 == 1 then
                    v_u_58("Positive")
                    return {
                        ["Text"] = { "[Trade completed.]" }
                    }
                end
                if v312 == 0 then
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[Not enough fragments.]" }
                    }
                end
                if v312 == 2 then
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[You already reached the maximum capacity.]" }
                    }
                end
                if v312 ~= 3 then
                    return {
                        ["Text"] = { "..." }
                    }
                end
                v_u_58("Negative")
                return {
                    ["Text"] = { "[You\'re not a crew captain.]" }
                }
            end
        }
    }
    return v313
end
local function v_u_319()
    local v315 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "1")
    if not v315 then
        v_u_58("Negative")
        return {
            ["Text"] = { "Get out of here before I kill you." }
        }
    end
    if v315 == 0 then
        return {
            ["Text"] = { "That was a nice fruit." }
        }
    end
    if v315 == 1 then
        v_u_58("Explain")
        return {
            ["Text"] = { "Where is it? Bring me an expensive Blox Fruit!" }
        }
    end
    if v315 == 2 then
        local v316 = {
            ["Text"] = { "I see. Let me take a closer look." },
            ["Option1"] = {
                ["Label"] = "Give",
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "3")) }
                    }
                end
            }
        }
        return v316
    end
    local v317 = {
        ["Text"] = { "You seem strong. Are you here to join our organization?" }
    }
    local v318 = {
        ["Label"] = "Sure...",
        ["Text"] = { "Bring me an expensive Blox Fruit to prove yourself worthy of speaking to Swan." },
        ["Option1"] = {
            ["Label"] = "Alright",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TalkTrevor", "2")
                return {
                    ["Text"] = { "Don\'t disappoint me." }
                }
            end
        }
    }
    v317.Option1 = v318
    return v317
end
local function v_u_323()
    local v320 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "1")
    if not v320 then
        return {
            ["Text"] = { "[Gone.]" }
        }
    end
    local v322 = {
        ["Text"] = { "Interested in buying this sword I recently acquired?\nName: " .. v320 .. "\nPrice: <Color=Green>$2,000,000<Color=/>" },
        ["Option1"] = {
            ["Label"] = "Purchase",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                local v321 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("LegendarySwordDealer", "2")
                if v321 == 1 then
                    v_u_58("Positive")
                    return {
                        ["Text"] = { "[Item purchased.]" }
                    }
                end
                if v321 == 0 then
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[Not enough Money.]" }
                    }
                end
                if v321 ~= 2 then
                    return {
                        ["Text"] = { "[Gone.]" }
                    }
                end
                v_u_58("Negative")
                return {
                    ["Text"] = { "[You already own this item.]" }
                }
            end
        }
    }
    return v322
end
local function v_u_327()
    local v324, v325 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ColorsDealer", "1")
    return v324 == 1 and {
        ["Text"] = { "Sorry, your Aura ability is not strong enough yet." }
    } or (v324 and {
        ["Text"] = { "Want to learn the <Recipe> for this Aura drink?\nName: " .. v324 .. "\nTier: " .. (v325 >= 3 and "<Color=Purple>LEGENDARY<Color=/>" or "Rare") },
        ["Option1"] = {
            ["Label"] = "Learn",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                local v326 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ColorsDealer", "2")
                return v326 == 1 and {
                    ["Text"] = { "[Recipe obtained.]" }
                } or (v326 == 0 and {
                    ["Text"] = { "[Not enough money.]" }
                } or (v326 == 2 and {
                    ["Text"] = { "[You already know this recipe.]" }
                } or {
                    ["Text"] = { "[Gone.]" }
                }))
            end
        }
    } or {
        ["Text"] = { "[Gone.]" }
    })
end
local function v_u_330(_)
    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("AccessoryTalk", "Parlus") == 0 then
        local v329 = {
            ["Text"] = { "LOL DUDE I JUST BOUGHT THIS BLACK CAPE FOR 100K ROBUX FROM SOME KID, HE SAID IT BOOSTS MY ATTACKS AND STUFF. WANNA BUY IT FOR <Color=Green>$50,000<Color=/> BRO? DUDE FAST I GTG CHURCH!!" },
            ["Option1"] = {
                ["Label"] = "Deal.",
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    local v328 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyItem", "Black Cape")
                    if v328 == 1 then
                        v_u_58("Positive")
                        return {
                            ["Text"] = { "[Item purchased.]" }
                        }
                    end
                    if v328 == 0 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[Not enough Money.]" }
                        }
                    end
                    if v328 ~= 2 then
                        return {
                            ["Text"] = { "..." }
                        }
                    end
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[You already own this item.]" }
                    }
                end
            }
        }
        return v329
    else
        v_u_58("Negative")
        return {
            ["Text"] = { "Dude. You\'re not ready yet, bro." }
        }
    end
end
local function v_u_333(_)
    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("AccessoryTalk", "Yoshi") == 0 then
        local v332 = {
            ["Text"] = { "Would you like to buy a Tomoe Ring accessory for <Color=Green>$500,000<Color=/>? It will boost the damage from your Blox Fruit attacks." },
            ["Option1"] = {
                ["Label"] = "Sure.",
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    local v331 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyItem", "Tomoe Ring")
                    if v331 == 1 then
                        v_u_58("Positive")
                        return {
                            ["Text"] = { "[Item purchased.]" }
                        }
                    end
                    if v331 == 0 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[Not enough Money.]" }
                        }
                    end
                    if v331 ~= 2 then
                        return {
                            ["Text"] = { "..." }
                        }
                    end
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[You already own this item.]" }
                    }
                end
            }
        }
        return v332
    else
        v_u_58("Negative")
        return {
            ["Text"] = { "You\'re not ready yet, brat." }
        }
    end
end
local function v_u_337(_)
    local v334 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ThunderGodTalk", true)
    if v334 then
        if v334 == 2 then
            v_u_58("Negative")
            return {
                ["Text"] = { "[You already own this item.]" }
            }
        else
            local v336 = {
                ["Text"] = { "Would you like me to teach you about Pole (2nd Form) for <Color=Purple>\198\1465,000<Color=/>?" },
                ["Option1"] = {
                    ["Label"] = "Sure",
                    ["Text"] = { "" },
                    ["JumpTo"] = function()
                        local v335 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ThunderGodTalk")
                        if v335 == 1 then
                            v_u_58("Positive")
                            return {
                                ["Text"] = { "[Item purchased.]" }
                            }
                        end
                        if v335 == 0 then
                            v_u_58("Negative")
                            return {
                                ["Text"] = { "[Not enough fragments.]" }
                            }
                        end
                        if v335 ~= 2 then
                            return {
                                ["Text"] = { "..." }
                            }
                        end
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[You already own this item.]" }
                        }
                    end
                }
            }
            return v336
        end
    else
        v_u_58("Negative")
        return {
            ["Text"] = { "Sorry, I can\'t teach you anything yet. Talk to me again once you unlock all your skills on Pole (1st Form) and Rumble." }
        }
    end
end
local function v_u_340(_)
    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("AccessoryTalk", "Hasan") == 0 then
        local v339 = {
            ["Text"] = { "Sup\' my G, just finessed this Swordsman Hat LMAOO. Y\'all finna buy some of this merch for <Color=Green>$150,000<Color=/>?" },
            ["Option1"] = {
                ["Label"] = "Sure homie.",
                ["Text"] = { "" },
                ["JumpTo"] = function()
                    local v338 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyItem", "Swordsman Hat")
                    if v338 == 1 then
                        v_u_58("Positive")
                        return {
                            ["Text"] = { "[Item purchased.]" }
                        }
                    end
                    if v338 == 0 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[Not enough Money.]" }
                        }
                    end
                    if v338 ~= 2 then
                        return {
                            ["Text"] = { "..." }
                        }
                    end
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[You already own this item.]" }
                    }
                end
            }
        }
        return v339
    else
        v_u_58("Negative")
        return {
            ["Text"] = { "You\'re not ready yet, homie." }
        }
    end
end
local function v_u_345()
    local v341 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk", "Start")
    if v341 == 0 then
        local v343 = {
            ["Text"] = { "Do you want to know about your Instinct mastery status, rookie?" },
            ["Option1"] = {
                ["Label"] = "Status",
                ["JumpTo"] = function()
                    local v342 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk", "Status")
                    v_u_58("Explain")
                    return {
                        ["Text"] = { "Hmm... Your current mastery exp. seems to be " .. (v342 or "[error]") }
                    }
                end
            }
        }
        return v343
    elseif v341 == 1 then
        local v344 = {
            ["Text"] = {
                "Hey... want to learn Instinct?",
                "The power of Instinct allows you to <Color=Yellow>sense the presence<Color=/> of others as well <Color=Yellow>dodging attacks<Color=/>.",
                "Your Instinct will be <Color=Red>weak<Color=/> at first, allowing you only to dodge twice and have a small range of sense, but through constant dodging you will be able to <Color=Green>train<Color=/> it and gain a maximum of eight dodges as well as an extended vision range.",
                "Would you like to purchase Instinct for <Color=Green>$750,000<Color=/>?"
            },
            ["Option1"] = {
                ["Label"] = "Learn",
                ["JumpTo"] = function()
                    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk", "Buy") == 0 then
                        v_u_58("Positive")
                        return {
                            ["Text"] = { "[Instinct learned. Press [E] to activate it.]" }
                        }
                    else
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[Not enough money.]" }
                        }
                    end
                end
            }
        }
        return v344
    else
        v_u_58("Negative")
        return {
            ["Text"] = { "I am the strongest pirate to ever live, I will not have any weaklings among my crew. Come back when you\'re stronger." }
        }
    end
end
local function v_u_351()
    local v346 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk2", "Start")
    local v_u_347 = {
        ["Text"] = { "Would you like to purchase Instinct V2 for <Color=Green>$5,000,000<Color=/>? This upgrade allows you to see the level and hotbar of your opponents, upgrades your dodges cooldown, lessens the blur on your screen, predicts attacks and enables faster dashing towards players in combat." },
        ["Option1"] = {
            ["Label"] = "Learn",
            ["JumpTo"] = function()
                if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("KenTalk2", "Buy") == 0 then
                    v_u_58("Positive")
                    return {
                        ["Text"] = { "[Instinct upgraded.]" }
                    }
                else
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[Not enough money.]" }
                    }
                end
            end
        }
    }
    if v346 == 0 then
        v_u_58("Positive")
        return {
            ["Text"] = { "Congratulations, you already know Instinct V2." }
        }
    end
    if v346 == 2 then
        v_u_58("Explain")
        return {
            ["Text"] = { "Hey, if you bring me a decent meal I can teach you something." }
        }
    end
    if v346 == 4 then
        local v348 = {
            ["Text"] = { "Delicious!" }
        }
        local v349 = {
            ["Label"] = "No problem",
            ["Text"] = { "Thank you so much, young one. I\'d like to reward you, by teaching you something I learned a few decades ago, when I was still a pirate.", "Would you like to learn more about it?" },
            ["Option1"] = {
                ["Label"] = "Yeah",
                ["JumpTo"] = function()
                    return v_u_347
                end
            }
        }
        v348.Option1 = v349
        return v348
    end
    if v346 == 5 then
        v_u_58("Negative")
        local v350 = {
            ["Text"] = { "Not enough, I need more food!" },
            ["Option1"] = {
                ["Label"] = "Sorry",
                ["Text"] = { "Bring me more food!" }
            }
        }
        return v350
    end
    if v346 == 6 then
        v_u_58("Explain")
        return {
            ["Text"] = { "Nice, you found 3 fruits, but I\'m a picky person. I want to eat this in a bowl, can you do that for me?" }
        }
    end
    if v346 == 1 then
        return v_u_347
    end
    v_u_58("Negative")
    return {
        ["Text"] = { "Go away, weakling." }
    }
end
local function v_u_357(p352)
    local v353 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("LoveLetter", p352)
    if v353 == 0 then
        local v354 = {
            ["Text"] = { "\"YO BRO when i say mygame43 master of me it for get unban not for him be my real master. only you my master. you my master. forever bro.\"" },
            ["Option1"] = {
                ["Label"] = "LOL",
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { "[Love Letter #1 acquired.]" }
                    }
                end
            }
        }
        return v354
    end
    if v353 == 1 then
        local v355 = {
            ["Text"] = { "\"omg frien me in discor again plz bro ill respect u from now on omg u have all my respect for defeating my enemies in nsuns :c\"" },
            ["Option1"] = {
                ["Label"] = "LOL",
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { "[Love Letter #2 acquired.]" }
                    }
                end
            }
        }
        return v355
    end
    if v353 ~= 2 then
        return {
            ["Text"] = { "..." }
        }
    end
    local v356 = {
        ["Text"] = { "\"omg u know well i hate wenlock dont interfere the son vs the son! yes masta i have a respect but dont try to surpass my limite\"" },
        ["Option1"] = {
            ["Label"] = "LOL",
            ["JumpTo"] = function()
                return {
                    ["Text"] = { "[Love Letter #3 acquired.]" }
                }
            end
        }
    }
    return v356
end
local function v_u_363()
    local v358 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("IndraTalk")
    if v358 == 0 then
        local v359 = {
            ["Text"] = { "OMG IF U HAVE ALL THE LOVE LETTERS TALK TO MASTER ROBOT NO ME!!" },
            ["Option1"] = {
                ["Label"] = "k",
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { "vroom vroom homie" }
                    }
                end
            }
        }
        return v359
    end
    if v358 ~= 1 then
        if v358 ~= 2 then
            return {
                ["Text"] = { "thx noob i scam u now i block!!" }
            }
        end
        local v360 = {
            ["Text"] = { "me and robot are homie now he has gived me rumble fruit" },
            ["Option1"] = {
                ["Label"] = "k",
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { "dont talk to my masta or ill hakai u" }
                    }
                end
            }
        }
        return v360
    end
    local v361 = {
        ["Text"] = { "omg yo bro are u frien with my masta robot??" }
    }
    local v362 = {
        ["Label"] = "u know well",
        ["Text"] = { "omg can u say him to forgive me plz bro? i has sayed mygame43 is my master but i lie for i get unban in blox fruits after using autofarm hack" },
        ["Option1"] = {
            ["Label"] = "sure thing bro",
            ["Text"] = { "omg thx bro go find my love letters and expose them at my masta. plz!", "[Son quest started.]" }
        }
    }
    v361.Option1 = v362
    return v361
end
local function v_u_374()
    local v364 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RobotTalk")
    if v364 == 0 then
        local v365 = {
            ["Text"] = { "idk of u" },
            ["Option1"] = {
                ["Label"] = "k",
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { "k" }
                    }
                end
            }
        }
        return v365
    elseif v364 == 1 then
        v_u_58("Negative")
        local v366 = {
            ["Text"] = { "i cant respect you yet..." }
        }
        local v367 = {
            ["Label"] = "respect me",
            ["Text"] = { "OMG I SAID I CANT RESPECT U YET BRO! U NEED TO EARN MY RESPECT NOT ASK FOR IT!!! " },
            ["Option1"] = {
                ["Label"] = ":( k",
                ["Text"] = { "K" }
            }
        }
        v366.Option1 = v367
        return v366
    elseif v364 == 2 then
        local v368 = {
            ["Text"] = { "what do u need bro" }
        }
        local v369 = {
            ["Label"] = "respect me well",
            ["Text"] = {
                "x",
                "xx",
                "XXXXXX",
                "XXXXXXXXXXXXOMGGMGOMGMGGMG I SURE RESPECT U WELL BRO",
                "u have earned all my respect for reaching lvl 350! yo bro can u help me with a quest plz?"
            }
        }
        local v370 = {
            ["Label"] = "fast",
            ["Text"] = { "K", "yo bro have u seen my son indra? he escaped yesterday when i caught him cheating with my homie mygame43 plz help me capture him bro \240\159\152\173" },
            ["Option1"] = {
                ["Label"] = "for sure g",
                ["Text"] = { "omg ur a real homie thx" }
            }
        }
        v369.Option1 = v370
        v368.Option1 = v369
        return v368
    elseif v364 == 3 or v364 == 4 then
        v_u_58("Negative")
        local v371 = {
            ["Text"] = { "im busy playing nsuns in this moment go find my son indra" },
            ["Option1"] = {
                ["Label"] = "k",
                ["Text"] = { "omg talk to me later bro" }
            }
        }
        return v371
    elseif v364 == 5 then
        v_u_58("Positive")
        local v372 = {
            ["Text"] = { "cri cri cri my son still loves me \240\159\152\173\240\159\152\173\240\159\152\173 THX BRO UR A REAL G U HAVE 100% MY RESPECT NOW! AND I HAVE HACKED UR <Dark Blade> GO SEE!!!" },
            ["Option1"] = {
                ["Label"] = "xomg",
                ["Text"] = { "YEYE IF U NEED ANYTHING JUST TELL ME NO SHAME U KNOW WELL THATS WHAT HOMIES ARE FOR" }
            }
        }
        return v372
    else
        if v364 ~= 6 then
            return {
                ["Text"] = { "..." }
            }
        end
        local v373 = {
            ["Text"] = { "hm" },
            ["Option1"] = {
                ["Label"] = "mission",
                ["Text"] = { "go PM ffudd10 in roblox and tell him the $avage is after him \240\159\164\161" }
            }
        }
        return v373
    end
end
local function v_u_377(p375)
    local v376 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RemoveFruit", p375)
    if v376 == 1 then
        v_u_58("Positive")
        return {
            ["Text"] = { "[Blox Fruit removed.]" }
        }
    end
    if v376 == 0 then
        v_u_58("Negative")
        return {
            ["Text"] = { "[Not enough Money.]" }
        }
    end
    if v376 == 2 then
        v_u_58("Negative")
        return {
            ["Text"] = { "[You don\'t have a Blox Fruit.]" }
        }
    end
    if v376 == 3 then
        v_u_58("Negative")
        return {
            ["Text"] = { "[Stop using your ability first.]" }
        }
    end
    if v376 ~= 4 then
        return {
            ["Text"] = { "..." }
        }
    end
    v_u_58("Negative")
    return {
        ["Text"] = { "[Disable your transformation first.]" }
    }
end
local function v_u_381(p378, p379)
    local v380 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyHaki", p378)
    if v380 == 1 then
        v_u_58("Positive")
        return {
            ["Text"] = { "[" .. p379 .. " learned.]" }
        }
    end
    if v380 == 0 then
        v_u_58("Negative")
        return {
            ["Text"] = { "[Not enough Money.]" }
        }
    end
    if v380 == 2 then
        v_u_58("Negative")
        return {
            ["Text"] = { "[You already know this ability.]" }
        }
    end
end
local function v_u_383(_)
    return {
        ["Text"] = { game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyBlackLeg", true) == 1 and "It seems you already know this style. Would you like to start using it again?" or "Would you like to learn the Dark Step fighting style for <Color=Green>$150,000<Color=/>? This style allows you to attack your opponents with powerful kicks and has 4 special skills." },
        ["Option1"] = {
            ["Label"] = "Learn",
            ["JumpTo"] = function()
                local v382 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyBlackLeg")
                if v382 == 1 then
                    v_u_58("Positive")
                    return {
                        ["Text"] = { "[Dark Step learned.]" }
                    }
                end
                if v382 == 0 then
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[Not enough Money.]" }
                    }
                end
                if v382 == 2 then
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[You already know this fighting style.]" }
                    }
                end
            end
        }
    }
end
local function v_u_385(_)
    return {
        ["Text"] = { game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyElectro", true) == 1 and "It seems you already know this style. Would you like to start using it again?" or "Would you like to learn the Electric fighting style for <Color=Green>$500,000<Color=/>? This style allows you to shock your opponents with electric attacks and has 3 special skills." },
        ["Option1"] = {
            ["Label"] = "Learn",
            ["JumpTo"] = function()
                local v384 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyElectro")
                if v384 == 1 then
                    v_u_58("Positive")
                    return {
                        ["Text"] = { "[Electric learned.]" }
                    }
                end
                if v384 == 0 then
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[Not enough Money.]" }
                    }
                end
                if v384 == 2 then
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[You already know this fighting style.]" }
                    }
                end
            end
        }
    }
end
local function v_u_388(_)
    local v386 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuySuperhuman", true)
    if v386 ~= 3 then
        return {
            ["Text"] = { v386 == 1 and "It seems you already know this style. Would you like to start using it again?" or "Would you like to learn the Superhuman fighting style for <Color=Green>$3,000,000<Color=/>? This style allows you to destroy your opponents body with powerful attacks and has 3 special skills." },
            ["Option1"] = {
                ["Label"] = "Learn",
                ["JumpTo"] = function()
                    local v387 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuySuperhuman")
                    if v387 == 1 then
                        v_u_58("Positive")
                        return {
                            ["Text"] = { "[Superhuman learned.]" }
                        }
                    end
                    if v387 == 0 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[Not enough Money.]" }
                        }
                    end
                    if v387 == 2 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[You already know this fighting style.]" }
                        }
                    end
                    if v387 == 3 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[You\'re not strong enough yet.]" }
                        }
                    end
                end
            }
        }
    end
    v_u_58("Negative")
    return {
        ["Text"] = { "You\'re not strong enough yet. Keep practicing your martial arts!" }
    }
end
local function v_u_391(_)
    local v389 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyDeathStep", true)
    if v389 ~= 3 then
        return {
            ["Text"] = { v389 == 1 and "It seems you already know this style. Would you like to start using it again?" or "Would you like to learn the Death Step fighting style for <Color=Green>$2,500,000<Color=/> and <Color=Purple>\198\1465,000<Color=/>? This style allows you to destroy your opponents body with powerful kicks and has 4 special skills." },
            ["Option1"] = {
                ["Label"] = "Learn",
                ["JumpTo"] = function()
                    local v390 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyDeathStep")
                    if v390 == 1 then
                        v_u_58("Positive")
                        return {
                            ["Text"] = { "[Death Step learned.]" }
                        }
                    end
                    if v390 == 0 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[Not enough money or fragments.]" }
                        }
                    end
                    if v390 == 2 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[You already know this fighting style.]" }
                        }
                    end
                    if v390 == 3 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[You\'re not strong enough yet.]" }
                        }
                    end
                end
            }
        }
    end
    v_u_58("Negative")
    return {
        ["Text"] = { "Come back when you\'re prepared enough." }
    }
end
local function v_u_394(_)
    local v392 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuySharkmanKarate", true)
    if typeof(v392) == "string" then
        return {
            ["Text"] = { v392 }
        }
    end
    if v392 ~= 3 then
        return {
            ["Text"] = { v392 == 1 and "As an apprentice, I can only teach you so much. You should speak with my master in the Submerged Island to learn more. In the meantime, would you like to start using this fighting style again?" or "Would you like to learn the Sharkman Karate fighting style for <Color=Green>$2,500,000<Color=/> and <Color=Purple>\198\1465,000<Color=/>? This style allows the manipulation of water to attack your opponents with it. It also has 3 special skills." },
            ["Option1"] = {
                ["Label"] = "Learn",
                ["JumpTo"] = function()
                    local v393 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
                    if v393 == 1 then
                        v_u_58("Positive")
                        return {
                            ["Text"] = { "[Sharkman Karate learned.]" }
                        }
                    end
                    if v393 == 0 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[Not enough money or fragments.]" }
                        }
                    end
                    if v393 == 2 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[You already know this fighting style.]" }
                        }
                    end
                    if v393 == 3 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[You\'re not strong enough yet.]" }
                        }
                    end
                end
            }
        }
    end
    v_u_58("Explain")
    return {
        ["Text"] = { "Thanks for finding my keys, but I can\'t teach you anything yet! Come back when you\'re prepared enough." }
    }
end
local function v_u_397(_)
    local v395 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyDragonTalon", true)
    if typeof(v395) == "string" then
        return {
            ["Text"] = { v395 }
        }
    end
    if v395 ~= 3 then
        return {
            ["Text"] = { v395 == 1 and "It seems you already know this style. Would you like to start using it again?" or "Would you like to learn the Dragon Talon fighting style for <Color=Green>$3,000,000<Color=/> and <Color=Purple>\198\1465,000<Color=/>? This style allows the manipulation of fire to attack your opponents with it. It also has 3 special skills." },
            ["Option1"] = {
                ["Label"] = "Learn",
                ["JumpTo"] = function()
                    local v396 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyDragonTalon")
                    if v396 == 1 then
                        v_u_58("Positive")
                        return {
                            ["Text"] = { "[Dragon Talon learned.]" }
                        }
                    end
                    if v396 == 0 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[Not enough money or fragments.]" }
                        }
                    end
                    if v396 == 2 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[You already know this fighting style.]" }
                        }
                    end
                    if v396 ~= 3 then
                        return {
                            ["Text"] = { v396 }
                        }
                    end
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[You\'re not strong enough yet.]" }
                    }
                end
            }
        }
    end
    v_u_58("Explain")
    return {
        ["Text"] = { "Thanks for providing me with a Fire Essence, but I can\'t teach you anything yet! Come back when you\'re prepared enough." }
    }
end
local function v_u_400(_)
    local v398 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuySanguineArt", true)
    return typeof(v398) == "string" and {
        ["Text"] = { v398 }
    } or {
        ["Text"] = { v398 == 1 and "It seems you already know this style. Would you like to start using it again?" or "Would you like to learn the Sanguine Art fighting style for <Color=Green>$5,000,000<Color=/> and <Color=Purple>\198\1465,000<Color=/>? This style allows the manipulation of darkness to attack your opponents with it. It also has 3 special skills." },
        ["Option1"] = {
            ["Label"] = "Learn",
            ["JumpTo"] = function()
                local v399 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuySanguineArt")
                if v399 == 1 then
                    v_u_58("Positive")
                    return {
                        ["Text"] = { "[Sanguine Art learned.]" }
                    }
                end
                if v399 == 0 then
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[Not enough money or fragments.]" }
                    }
                end
                if v399 == 2 then
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[You already know this fighting style.]" }
                    }
                end
                if v399 == 3 then
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[You\'re not strong enough yet.]" }
                    }
                end
            end
        }
    }
end
local function v_u_403(_)
    local v401 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyGodhuman", true)
    if typeof(v401) == "string" then
        return {
            ["Text"] = { v401 }
        }
    end
    if v401 ~= 3 then
        return {
            ["Text"] = { v401 == 1 and "It seems you already know this style. Would you like to start using it again?" or "Would you like to learn the Godhuman fighting style for <Color=Green>$5,000,000<Color=/> and <Color=Purple>\198\1465,000<Color=/>? This style allows you to annihilate your opponents with godlike attacks and has 4 special skills." },
            ["Option1"] = {
                ["Label"] = "Learn",
                ["JumpTo"] = function()
                    local v402 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyGodhuman")
                    if v402 == 1 then
                        v_u_58("Positive")
                        return {
                            ["Text"] = { "[Godhuman learned.]" }
                        }
                    end
                    if v402 == 0 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[Not enough money or fragments.]" }
                        }
                    end
                    if v402 == 2 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[You already know this fighting style.]" }
                        }
                    end
                    if v402 == 3 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[You\'re not strong enough yet.]" }
                        }
                    end
                end
            }
        }
    end
    v_u_58("Negative")
    return {
        ["Text"] = { "Come back when you\'re prepared enough." }
    }
end
local function v_u_406(_)
    local v404 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyElectricClaw", true)
    if typeof(v404) == "string" then
        return {
            ["Text"] = { v404 }
        }
    end
    if v404 == 4 then
        v_u_58("Explain")
        return {
            ["Text"] = { "You seem to have potential. Alright, if you can go to the <Color=Yellow>Mansion<Color=/> within <Color=Red>30 seconds<Color=/>, I\'ll consider telling you." },
            ["Option1"] = {
                ["Label"] = "Ok",
                ["JumpTo"] = function()
                    game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyElectricClaw", "Start")
                    return {
                        ["Text"] = { "GO, YOU HAVE 30 SECONDS!" }
                    }
                end
            }
        }
    end
    if v404 ~= 3 then
        return {
            ["Text"] = { v404 == 1 and "It seems you already know this style. Would you like to start using it again?" or "Would you like to learn the Electric Claw fighting style for <Color=Green>$3,000,000<Color=/> and <Color=Purple>\198\1465,000<Color=/>? This style allows the use of electric claws to pierce your opponents. It also has 3 special skills." },
            ["Option1"] = {
                ["Label"] = "Learn",
                ["JumpTo"] = function()
                    local v405 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyElectricClaw")
                    if v405 == 1 then
                        v_u_58("Positive")
                        return {
                            ["Text"] = { "[Electric Claw learned.]" }
                        }
                    end
                    if v405 == 0 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[Not enough money or fragments.]" }
                        }
                    end
                    if v405 == 2 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[You already know this fighting style.]" }
                        }
                    end
                    if v405 == 3 then
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[You\'re not strong enough yet.]" }
                        }
                    end
                end
            }
        }
    end
    v_u_58("Explain")
    return {
        ["Text"] = { "Good job, but I can\'t teach you anything yet! Come back when you\'re prepared enough." }
    }
end
local function v_u_408(_)
    return {
        ["Text"] = { game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyFishmanKarate", true) == 1 and "It seems you already know this style. Would you like to start using it again?" or "Would you like to learn the Water Kung-fu fighting style for <Color=Green>$750,000<Color=/>? This style allows the manipulation of water to attack your opponents with it. It also has 3 special skills." },
        ["Option1"] = {
            ["Label"] = "Learn",
            ["JumpTo"] = function()
                local v407 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
                if v407 == 1 then
                    v_u_58("Positive")
                    return {
                        ["Text"] = { "[Water Kung-fu learned.]" }
                    }
                end
                if v407 == 0 then
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[Not enough Money.]" }
                    }
                end
                if v407 == 2 then
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[You already know this fighting style.]" }
                    }
                end
            end
        }
    }
end
local function v_u_415(p_u_409, p_u_410)
    local v411 = "<Color=Green>$" .. v_u_10.commaValue(v_u_57:GetLegacyBeliItems()[p_u_409].Price) .. "<Color=/>\n"
    local v414 = {
        ["Text"] = { "Name: " .. p_u_409 .. "\nDescription: " .. (v_u_57:GetLegacyBeliItems()[p_u_409].Description or "None") .. "\nPrice: " .. v411 },
        ["Option1"] = {
            ["Label"] = "Purchase",
            ["Text"] = { "" },
            ["JumpTo"] = function()
                local v412, v413 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyItem", p_u_409)
                if v412 == 1 then
                    v_u_58("Positive")
                    return {
                        ["Text"] = { "[Item purchased.]" }
                    }
                end
                if v412 == 0 then
                    v_u_58("Negative")
                    return {
                        ["Text"] = { "[Not enough Money.]" }
                    }
                end
                if v412 == 2 then
                    v_u_58("Explain")
                    return {
                        ["Text"] = { "[You already own this item.]" }
                    }
                end
                if v412 ~= 3 then
                    return {
                        ["Text"] = { "..." }
                    }
                end
                v_u_58("Negative")
                return {
                    ["Text"] = { "[You need to be Level " .. v413 .. " to purchase this item.]" }
                }
            end
        },
        ["Option2"] = {
            ["Label"] = "Return",
            ["JumpTo"] = function()
                return p_u_410:Get()
            end
        }
    }
    return v414
end
local function v_u_418(p416)
    local v417 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyBoat", p416)
    warn(p416, v417)
    if v417 == 1 then
        v_u_58("Positive")
        return {
            ["Text"] = { "[Boat purchased.]" }
        }
    end
    if v417 == 0 then
        v_u_58("Negative")
        return {
            ["Text"] = { "[Not enough Money.]" }
        }
    end
    if v417 == 2 then
        v_u_58("Explain")
        return {
            ["Text"] = { "[Purchase failed because the boat spawn is being obstructed by another boat.]" }
        }
    end
    if v417 == 3 then
        v_u_58("Negative")
        return {
            ["Text"] = { "[You don\'t own this Game Pass.]" }
        }
    end
    if v417 == 4 then
        v_u_58("Negative")
        return {
            ["Text"] = { "[Boat locked. You cannot purchase this boat yet.]" }
        }
    end
end
local function v_u_439(p419)
    local v420 = {}
    local v_u_421
    if p419 == "Pirate" then
        v_u_421 = {
            { "Dinghy [Free]", "Dinghy" },
            { "Sloop [$300]", "PirateSloop" },
            { "Brigade [$1,000]", "PirateBrigade" },
            { "Grand Brigade [$4,000]", "PirateGrandBrigade", "PirateBrigade" }
        }
    elseif p419 == "Marine" or p419 == "Marine2" then
        v_u_421 = {
            { "Dinghy [Free]", "Dinghy" },
            { "Sloop [$150]", "MarineSloop" },
            { "Brigade [$600]", "MarineBrigade" },
            { "Grand Brigade [$2,000]", "MarineGrandBrigade", "MarineBrigade" }
        }
        if p419 == "Marine2" then
            table.remove(v_u_421, 1)
        end
    else
        v_u_421 = p419 == "Premium" and {
            { "Miracle [Free]", "Miracle" },
            { "The Sentinel [$1,000]", "The Sentinel" },
            { "Guardian [$5,000]", "Guardian", "SwanShip" },
            { "Lantern [$5,000]", "Lantern", "FlowerShip" },
            { "Sleigh [$5,000]", "Sleigh", "Sleigh" },
            { "Beast Hunter [$5,000]", "Beast Hunter", "BeastHunter" }
        } or v420
    end
    if game.Players.LocalPlayer:FindFirstChild("BoatQuest") then
        local v_u_422 = { (1 / 0) }
        for _, v423 in pairs(workspace.NPCs:GetChildren()) do
            if v423.Name:match("Boat Dealer$") then
                local v424 = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - v423.HumanoidRootPart.Position).Magnitude
                if v424 < v_u_422[1] then
                    v_u_422 = { v424, v423 }
                end
            end
        end
        if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", v_u_422[2], "Check") then
            table.insert(v_u_421, { "Pardon me", function()
                    game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "BoatQuest", v_u_422[2])
                    return {
                        ["Text"] = { "Hey traveler, I recognize you. It\'s pleasant to see a familiar face around here." }
                    }
                end })
        end
    end
    local v425 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("GetUnlockables", "BoatDealer")
    v_u_12:RemoteEvent("RobloxAnalytics"):FireServer({
        ["Context"] = "SpokeToNPC",
        ["InternalName"] = "BoatDealer"
    })
    local v_u_426 = {}
    local v427 = {}
    local v428 = p419 == "Premium" and "[Game Pass] " or ""
    local v429 = #v_u_421 / 2
    __set_list(v427, 1, {"Select a " .. v428 .. "boat to purchase it. (1/" .. math.ceil(v429) .. ")"})
    v_u_426.Text = v427
    local v430 = #v_u_421 / 2
    local v431 = math.ceil(v430)
    local v432 = v_u_426
    local v433 = 1
    for v_u_434 = 1, #v_u_421 do
        local v435 = v_u_434 / 2
        local v436 = math.ceil(v435)
        v432["Option" .. v433] = {
            ["Label"] = v_u_421[v_u_434][3] and not v425[v_u_421[v_u_434][3]] and "LOCKED" or v_u_421[v_u_434][1],
            ["JumpTo"] = function()
                local v437 = v_u_421[v_u_434][2]
                if typeof(v437) == "function" then
                    return v_u_421[v_u_434][2]()
                else
                    return v_u_418(v_u_421[v_u_434][2])
                end
            end
        }
        v433 = v433 + 1
        if v_u_421[v_u_434 + 1] and v433 == 3 then
            local v_u_438 = {
                ["Text"] = { "Select a" .. (p419 == "Premium" and "n unlockable" or "") .. " boat to purchase it. (" .. v436 + 1 .. "/" .. v431 .. ")" }
            }
            v432["Option" .. v433] = {
                ["Label"] = "Next",
                ["JumpTo"] = function()
                    return v_u_438
                end
            }
            v432 = v_u_438
            v433 = 1
        elseif not v_u_421[v_u_434 + 1] then
            v432["Option" .. v433] = {
                ["Label"] = "Back",
                ["JumpTo"] = function()
                    return v_u_426
                end
            }
        end
    end
    return v_u_426
end
local function v_u_441(p440)
    require(game.ReplicatedStorage.Controllers.UI.FruitShop):Open(p440)
    return {
        ["Text"] = { "..." }
    }
end
local function v_u_442()
    game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Main").CelebrationShop:SetAttribute("Opened", true)
    if not game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Main").CelebrationShop.Visible then
        game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Main").CelebrationShop:GetPropertyChangedSignal("Visible"):Wait()
    end
    game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Main").CelebrationShop:GetPropertyChangedSignal("Visible"):Wait()
    return {
        ["Text"] = { "..." }
    }
end
local function v_u_444(p443)
    if not game.ReplicatedStorage.Remotes.SubclassNetwork.EquipSubclass:InvokeServer(p443) then
        return {
            ["Text"] = { "Error" }
        }
    end
    v_u_5:Open(p443)
    v_u_5.screen:GetPropertyChangedSignal("Enabled"):Wait()
    return {
        ["Text"] = { "..." }
    }
end
local function v_u_457(p_u_445)
    v_u_4:GetUnlockedSubclasses()
    local v446 = v_u_4:GetRawData()
    local v_u_447 = v_u_4:GetSubclassData().Purchased[p_u_445] ~= nil
    local v448 = v446[p_u_445]
    local v_u_449 = v448.Passives.Base.Levels[1].Cost.Fragments
    local v450, v451 = v_u_20:InvokeServer(p_u_445)
    if v450 == 0 then
        return {
            ["Text"] = { "How did you make it in here...?" }
        }
    end
    if v450 == 1 then
        v_u_58("Explain")
        return {
            ["Text"] = { string.format("You want to become a %s? You\'ll need to %s. If you accept my quest, the progress of your other active Subclass quests will reset.", p_u_445, ({
                    ["Shipwright"] = "kill 20 Sharks",
                    ["Helmsman"] = "find 15 Treasure Islands"
                })[p_u_445]) },
            ["Option1"] = {
                ["Label"] = "Accept",
                ["JumpTo"] = function()
                    task.spawn(function()
                        v_u_21:InvokeServer(p_u_445)
                    end)
                    return {
                        ["Text"] = { "Cool. You can check back in with me to see your progress." }
                    }
                end
            }
        }
    end
    if v450 == 2 then
        local v453 = {
            ["Label"] = v_u_447 and "Equip" or "Buy",
            ["JumpTo"] = function()
                if v_u_447 then
                    return v_u_444(p_u_445)
                end
                local v452 = v_u_449 - v_u_16.Data.Fragments.Value
                if v452 < 1 then
                    return not game.ReplicatedStorage.Remotes.SubclassNetwork.PurchaseSubclass:InvokeServer(p_u_445) and {
                        ["Text"] = { "..." }
                    } or v_u_444(p_u_445)
                end
                v_u_58("Negative")
                return {
                    ["Text"] = { string.format("You need %s more Fragments.", v452) }
                }
            end
        }
        local v454 = v448.Description .. string.format(" Would you like to purchase the %s subclass for <Color=Purple>\198\146%s<Color=/>?", p_u_445, v_u_10.commaValue(v_u_449))
        if v_u_447 then
            v454 = ("Would you like to equip the %s subclass?"):format(p_u_445)
        end
        v_u_58("Explain")
        return {
            ["Text"] = { v454 },
            ["Option1"] = v453
        }
    end
    if v450 == 3 then
        local v455 = v451[1]
        local v456 = nil
        if p_u_445 == "Shipwright" then
            v456 = string.format("You\'ve got to kill %s more Sharks, kid.", v455)
        elseif p_u_445 == "Helmsman" then
            v456 = string.format("You need to discover %s more Mini Islands.", v455)
        end
        return {
            ["Text"] = { v456 }
        }
    end
    if v450 == 4 then
        v_u_58("Positive")
        return {
            ["Text"] = { string.format("Here\'s your reward. Talk to me again to become a %s.", p_u_445) }
        }
    end
end
local v655 = {
    ["WeaponDealer"] = {
        ["Title"] = "Weapon Dealer",
        ["Get"] = function(p_u_458)
            local v459 = {
                ["Text"] = { "Which gun would you like to purchase?" },
                ["Option1"] = {
                    ["Label"] = "Slingshot",
                    ["JumpTo"] = function()
                        return v_u_415("Slingshot", p_u_458)
                    end
                },
                ["Option2"] = {
                    ["Label"] = "Musket",
                    ["JumpTo"] = function()
                        return v_u_415("Musket", p_u_458)
                    end
                },
                ["Option3"] = {
                    ["Label"] = "Flintlock",
                    ["JumpTo"] = function()
                        return v_u_415("Flintlock", p_u_458)
                    end
                }
            }
            return v459
        end
    },
    ["AdvancedWeaponDealer"] = {
        ["Title"] = "Advanced Weapons Dealer",
        ["Get"] = function(p_u_460)
            local v461 = {
                ["Text"] = { "Got a keen eye for the finer things eh? Which weapon would you like to purchase?" },
                ["Option1"] = {
                    ["Label"] = "Refined Slingshot",
                    ["JumpTo"] = function()
                        return v_u_415("Refined Slingshot", p_u_460)
                    end
                },
                ["Option2"] = {
                    ["Label"] = "Dual Flintlock",
                    ["JumpTo"] = function()
                        return v_u_415("Dual Flintlock", p_u_460)
                    end
                },
                ["Option3"] = {
                    ["Label"] = "Cannon",
                    ["JumpTo"] = function()
                        return v_u_415("Cannon", p_u_460)
                    end
                }
            }
            return v461
        end
    },
    ["SwordDealer1"] = {
        ["Title"] = "Sword Dealer",
        ["Get"] = function(p_u_462)
            v_u_12:RemoteEvent("RobloxAnalytics"):FireServer({
                ["Context"] = "SpokeToNPC",
                ["InternalName"] = "SwordDealer1"
            })
            local v463 = {
                ["Text"] = { "Greetings, fellow swordsman. I sell beginner level swords of equal strength and skills. Which will you choose?" },
                ["Option1"] = {
                    ["Label"] = "Katana",
                    ["JumpTo"] = function()
                        return v_u_415("Katana", p_u_462)
                    end
                },
                ["Option2"] = {
                    ["Label"] = "Cutlass",
                    ["JumpTo"] = function()
                        return v_u_415("Cutlass", p_u_462)
                    end
                }
            }
            return v463
        end
    },
    ["SwordDealer2"] = {
        ["Title"] = "Sword Dealer of the West",
        ["Get"] = function(p_u_464)
            local v465 = {
                ["Text"] = { "Well go on then, which sword would you like to purchase?" },
                ["Option1"] = {
                    ["Label"] = "Dual Katana",
                    ["JumpTo"] = function()
                        return v_u_415("Dual Katana", p_u_464)
                    end
                },
                ["Option2"] = {
                    ["Label"] = "Iron Mace",
                    ["JumpTo"] = function()
                        return v_u_415("Iron Mace", p_u_464)
                    end
                }
            }
            return v465
        end
    },
    ["SwordDealer3"] = {
        ["Title"] = "Sword Dealer of the East",
        ["Get"] = function(p_u_466)
            local v467 = {
                ["Text"] = { "A bit far from home aren\'t ya? Which sword would you like to purchase?" },
                ["Option1"] = {
                    ["Label"] = "Triple Katana",
                    ["JumpTo"] = function()
                        return v_u_415("Triple Katana", p_u_466)
                    end
                },
                ["Option2"] = {
                    ["Label"] = "Pipe",
                    ["JumpTo"] = function()
                        return v_u_415("Pipe", p_u_466)
                    end
                }
            }
            return v467
        end
    },
    ["SwordDealer4"] = {
        ["Title"] = "Master Sword Dealer",
        ["Get"] = function(p_u_468)
            local v469 = {
                ["Text"] = { "Welcome, student of the blade. Which sword would you like to purchase?" },
                ["Option1"] = {
                    ["Label"] = "Dual-Headed Blade",
                    ["JumpTo"] = function()
                        return v_u_415("Dual-Headed Blade", p_u_468)
                    end
                },
                ["Option2"] = {
                    ["Label"] = "Bisento",
                    ["JumpTo"] = function()
                        return v_u_415("Bisento", p_u_468)
                    end
                }
            }
            return v469
        end
    },
    ["SwordDealer5"] = {
        ["Title"] = "Hidden Sword Dealer",
        ["Get"] = function(p_u_470)
            local v471 = {
                ["Text"] = { "...Which sword would you like to purchase?" },
                ["Option1"] = {
                    ["Label"] = "Soul Cane",
                    ["JumpTo"] = function()
                        return v_u_415("Soul Cane", p_u_470)
                    end
                }
            }
            return v471
        end
    },
    ["BoatDealer"] = {
        ["Title"] = "Boat Dealer",
        ["Get"] = function(_)
            return game.Players.LocalPlayer.Team == game.Teams.Pirates and v_u_439("Pirate") or v_u_439("Marine")
        end
    },
    ["LuxuryBoatDealer"] = {
        ["Title"] = "Luxury Boat Dealer",
        ["Get"] = function(_)
            return v_u_439("Premium")
        end
    },
    ["BoatDealerMarines"] = {
        ["Title"] = "Boat Dealer",
        ["Get"] = function(_)
            return v_u_439("Marine")
        end
    },
    ["BoatDealerMarines2"] = {
        ["Title"] = "Advanced Boat Dealer",
        ["Get"] = function(_)
            return v_u_439("Marine2")
        end
    },
    ["PartyShop"] = {
        ["Title"] = "Valentine Shop",
        ["Get"] = function(_)
            local v472 = {
                ["Text"] = { "Shop resets every hour!" },
                ["Option1"] = {
                    ["Label"] = "Continue",
                    ["JumpTo"] = function()
                        return v_u_442()
                    end
                }
            }
            return v472
        end
    },
    ["FruitShop"] = {
        ["Title"] = "Blox Fruit Dealer",
        ["Get"] = function(_)
            v_u_12:RemoteEvent("RobloxAnalytics"):FireServer({
                ["Context"] = "SpokeToNPC",
                ["InternalName"] = "FruitShop"
            })
            if require(game.ReplicatedStorage.Util.IsTransformed)(game.Players.LocalPlayer.Character, true, true) then
                return {
                    ["Text"] = { "If you want to buy something, you\'ll have to disable your transformation first." }
                }
            end
            local v473 = {
                ["Text"] = { "I search the world for Blox Fruits. When I find one, I will put it in stock here at my shop for you to buy. Otherwise, you can take your chances at finding one across the oceans.", "Buying here will grant you the powers a fruit beholds, not a physical fruit. Buying a new fruit will directly replace your existing one. Purchasing a fruit with <Color=Green>Robux<Color=/> will allow you to swap for it here at any time." },
                ["Option1"] = {
                    ["Label"] = "Continue",
                    ["JumpTo"] = function()
                        return v_u_441("FruitDealer")
                    end
                }
            }
            return v473
        end
    },
    ["FruitShop2"] = {
        ["Title"] = "Advanced Fruit Dealer",
        ["Get"] = function(_)
            v_u_12:RemoteEvent("RobloxAnalytics"):FireServer({
                ["Context"] = "SpokeToNPC",
                ["InternalName"] = "FruitShop2"
            })
            if require(game.ReplicatedStorage.Util.IsTransformed)(game.Players.LocalPlayer.Character, true, true) then
                return {
                    ["Text"] = { "If you want to buy something, you\'ll have to disable your transformation first." }
                }
            end
            local v474 = {
                ["Text"] = { "I search the world for Blox Fruits. When I find one, I will put it in stock here at my shop for you to buy. Otherwise, you can take your chances at finding one across the oceans.", "Buying here will grant you the powers a fruit beholds, not a physical fruit. Buying a new fruit will directly replace your existing one. Purchasing a fruit with <Color=Green>Robux<Color=/> will allow you to swap for it here at any time." },
                ["Option1"] = {
                    ["Label"] = "Continue",
                    ["JumpTo"] = function()
                        return v_u_441("AdvancedFruitDealer")
                    end
                }
            }
            return v474
        end
    },
    ["JoinPirates"] = {
        ["Title"] = "Pirate Recruiter",
        ["Get"] = function(_)
            v_u_12:RemoteEvent("RobloxAnalytics"):FireServer({
                ["Context"] = "SpokeToNPC",
                ["InternalName"] = "JoinPirates"
            })
            local v475 = {
                ["Text"] = { "Would you like to change your team to <Color=Red>pirates<Color=/>? Stop obeying all of these rules and fight for your own treasures!" },
                ["Option1"] = {
                    ["Label"] = "Join",
                    ["JumpTo"] = function()
                        if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam", "Pirates") == 0 then
                            v_u_58("Positive")
                            return {
                                ["Text"] = { "Welcome to the <Color=Red>pirates<Color=/> side!" }
                            }
                        else
                            v_u_58("Negative")
                            return {
                                ["Text"] = { "You can\'t change teams when you\'re In Combat!" }
                            }
                        end
                    end
                }
            }
            return v475
        end
    },
    ["JoinMarines"] = {
        ["Title"] = "Marine Recruiter",
        ["Get"] = function(_)
            v_u_12:RemoteEvent("RobloxAnalytics"):FireServer({
                ["Context"] = "SpokeToNPC",
                ["InternalName"] = "JoinMarines"
            })
            local v476 = {
                ["Text"] = { "Would you like to change your team to <Color=Blue>marines<Color=/>? Help us get rid of these no good thieves and bring them to justice!" },
                ["Option1"] = {
                    ["Label"] = "Join",
                    ["JumpTo"] = function()
                        if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam", "Marines") == 0 then
                            v_u_58("Positive")
                            return {
                                ["Text"] = { "Welcome to the <Color=Blue>marines<Color=/> side!" }
                            }
                        else
                            v_u_58("Negative")
                            return {
                                ["Text"] = { "You can\'t change teams when you\'re In Combat!" }
                            }
                        end
                    end
                }
            }
            return v476
        end
    },
    ["SpawnPoint"] = {
        ["Title"] = "Set Home Point",
        ["Get"] = function(_)
            v_u_12:RemoteEvent("RobloxAnalytics"):FireServer({
                ["Context"] = "SpokeToNPC",
                ["InternalName"] = "SpawnPoint"
            })
            local v477 = {
                ["Text"] = { "Would you like set your <Color=Blue>Home Point<Color=/> here? You can press the home button from any safe zone to return here!" },
                ["Option1"] = {
                    ["Label"] = "Accept",
                    ["JumpTo"] = function()
                        return v_u_119()
                    end
                }
            }
            return v477
        end
    },
    ["SickMan"] = {
        ["Title"] = "Sick Man",
        ["Get"] = function(_)
            local v478 = {
                ["Text"] = { "..." },
                ["Option1"] = {
                    ["Label"] = "Help",
                    ["JumpTo"] = function()
                        return v_u_120()
                    end
                }
            }
            return v478
        end
    },
    ["RichMan"] = {
        ["Title"] = "Rich Man",
        ["Get"] = function(_)
            local v479 = {
                ["Text"] = { "..." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_122()
                    end
                }
            }
            return v479
        end
    },
    ["Detective"] = {
        ["Title"] = "Military Detective",
        ["Get"] = function(_)
            local v480 = {
                ["Text"] = { "..." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_124()
                    end
                }
            }
            return v480
        end
    },
    ["TravelDressrosa"] = {
        ["Title"] = "Experienced Captain",
        ["Get"] = function(_)
            local v481 = {
                ["Text"] = { "..." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_129()
                    end
                }
            }
            return v481
        end
    },
    ["TravelZou"] = {
        ["Title"] = "Mr. Captain",
        ["Get"] = function(_)
            local v482 = {
                ["Text"] = { "..." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_131()
                    end
                }
            }
            return v482
        end
    },
    ["TravelMain"] = {
        ["Title"] = "Sea Captain",
        ["Get"] = function(_)
            local v483 = {
                ["Text"] = { "..." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_133()
                    end
                }
            }
            return v483
        end
    },
    ["Bartilo"] = {
        ["Title"] = "Bartilo",
        ["Get"] = function(_)
            local v484 = {
                ["Text"] = { "Hey." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_136()
                    end
                }
            }
            return v484
        end
    },
    ["Citizen"] = {
        ["Title"] = "Citizen",
        ["Get"] = function(_)
            local v485 = {
                ["Text"] = { "..." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_139()
                    end
                }
            }
            return v485
        end
    },
    ["RedHead"] = {
        ["Title"] = "King Red Head",
        ["Get"] = function(_)
            local v486 = {
                ["Text"] = { "Yooooo!" },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_127()
                    end
                }
            }
            return v486
        end
    },
    ["BountyHonorExpert"] = {
        ["Title"] = "Bounty/Honor Expert",
        ["Get"] = function(_)
            local v487 = {
                ["Text"] = { "You see those leaderboards? They display the top players of this game, I wouldn\'t mess with them if I were you." }
            }
            local v492 = {
                ["Label"] = "Why?",
                ["Text"] = { "Bounty and honor increase your damage and defense in PvP every 500,000 points. Would you like to know your current PvP boosts?" },
                ["Option1"] = {
                    ["Label"] = "Yes",
                    ["JumpTo"] = function()
                        local v488 = game.Players.LocalPlayer.leaderstats["Bounty/Honor"].Value
                        local v489 = { 0, 0 }
                        for v490, v491 in pairs(require(game.ReplicatedStorage.PvPBoosts)) do
                            if v490 <= v488 then
                                v489[1] = v489[1] + v491[1]
                                v489[2] = v489[2] + v491[2]
                            end
                        end
                        v_u_58("Explain")
                        return {
                            ["Text"] = { "You currently have +" .. string.format("%.14g", v489[1] * 100) .. "% defense and +" .. string.format("%.14g", v489[2] * 100) .. "% damage on PvP." }
                        }
                    end
                }
            }
            v487.Option1 = v492
            return v487
        end
    },
    ["MysteriousMan"] = {
        ["Title"] = "Mysterious Man",
        ["Get"] = function(_)
            local v493 = {
                ["Text"] = { "... Hey." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_146()
                    end
                }
            }
            return v493
        end
    },
    ["MartialArtsMaster"] = {
        ["Title"] = "Martial Arts Master",
        ["Get"] = function(_)
            local v494 = {
                ["Text"] = { "Hmmm..." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_388()
                    end
                }
            }
            return v494
        end
    },
    ["Manager"] = {
        ["Title"] = "Manager",
        ["Get"] = function(_)
            local v495 = {
                ["Text"] = { "..." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_143()
                    end
                }
            }
            return v495
        end
    },
    ["Customer"] = {
        ["Title"] = "Customer",
        ["Get"] = function(_)
            local v496 = {
                ["Text"] = { "What\'s up?" },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_150()
                    end
                }
            }
            return v496
        end
    },
    ["Butler"] = {
        ["Title"] = "Butler",
        ["Get"] = function(_)
            local v497 = {
                ["Text"] = { "Howdy." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_148()
                    end
                }
            }
            return v497
        end
    },
    ["Nerd"] = {
        ["Title"] = "Nerd",
        ["Get"] = function(_)
            local v498 = {
                ["Text"] = { "PFFFFTTTTTTTTTTTT..." },
                ["Option1"] = {
                    ["Label"] = "Sir...?",
                    ["JumpTo"] = function()
                        return v_u_154()
                    end
                }
            }
            return v498
        end
    },
    ["Alchemist"] = {
        ["Title"] = "Alchemist",
        ["Get"] = function(_)
            local v499 = {
                ["Text"] = { "Hello." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_158()
                    end
                }
            }
            return v499
        end
    },
    ["Wenlocktoad"] = {
        ["Title"] = "arowe",
        ["Get"] = function(_)
            local v500 = {
                ["Text"] = { "Greetings." },
                ["Option1"] = {
                    ["Label"] = "Sir?",
                    ["JumpTo"] = function()
                        return v_u_164()
                    end
                }
            }
            return v500
        end
    },
    ["CyborgTrainer"] = {
        ["Title"] = "",
        ["Get"] = function(_)
            local v501 = {
                ["Text"] = { "..." },
                ["Option1"] = {
                    ["Label"] = "...",
                    ["JumpTo"] = function()
                        return v_u_296()
                    end
                }
            }
            return v501
        end
    },
    ["Sabi"] = {
        ["Title"] = "Sabi",
        ["Get"] = function(_)
            local v502 = {
                ["Text"] = { "Hello." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_170()
                    end
                }
            }
            return v502
        end
    },
    ["Divine"] = {
        ["Title"] = "Divine",
        ["Get"] = function(_)
            local v503 = {
                ["Text"] = { "Hello." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return {
                            ["Text"] = { "..." }
                        }
                    end
                }
            }
            return v503
        end
    },
    ["Cyborg"] = {
        ["Title"] = "Cyborg",
        ["Get"] = function(_)
            local v504 = {
                ["Text"] = { "!!!" },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_174()
                    end
                }
            }
            return v504
        end
    },
    ["tort"] = {
        ["Title"] = "tort",
        ["Get"] = function(_)
            local v505 = {
                ["Text"] = { "Hey." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_308()
                    end
                }
            }
            return v505
        end
    },
    ["HornedMan"] = {
        ["Title"] = "Horned Man",
        ["Get"] = function(_)
            local v506 = {
                ["Text"] = { "Hey." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_298()
                    end
                }
            }
            return v506
        end
    },
    ["Flashback"] = {
        ["Title"] = "erin",
        ["Get"] = function(_)
            local v507 = {
                ["Text"] = { "NOOOOO I\'M GETTING A FLASHBACK AGAIN!" },
                ["Option1"] = {
                    ["Label"] = "Let me see",
                    ["JumpTo"] = function()
                        if _G.flashbacking then
                            return {
                                ["Text"] = { "Scene is already loading..." }
                            }
                        end
                        _G.flashbacking = true
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Flashback")
                        task.delay(66, function()
                            _G.flashbacking = nil
                        end)
                        return {
                            ["Text"] = { "Ok... wait a bit." }
                        }
                    end
                }
            }
            return v507
        end
    },
    ["layandikit12"] = {
        ["Title"] = "layandikit12",
        ["Get"] = function(_)
            return {
                ["Text"] = { "[Releasing next update.]" }
            }
        end
    },
    ["ArenaTrainer"] = {
        ["Title"] = "Arena Trainer",
        ["Get"] = function(_)
            local v508 = {
                ["Text"] = { "Hey, wanna test your strength?" },
                ["Option1"] = {
                    ["Label"] = "Sure",
                    ["JumpTo"] = function()
                        return {
                            ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ArenaTrainer")) }
                        }
                    end
                }
            }
            return v508
        end
    },
    ["Lunoven"] = {
        ["Title"] = "Lunoven",
        ["Get"] = function(_)
            local v509 = {
                ["Text"] = { "Hey." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return {
                            ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TokenAccessory", "Elite")) }
                        }
                    end
                }
            }
            return v509
        end
    },
    ["Tacomura"] = {
        ["Title"] = "Tacomura",
        ["Get"] = function(_)
            local v510 = {
                ["Text"] = { "Greetings." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return {
                            ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("TokenAccessory", "Player")) }
                        }
                    end
                }
            }
            return v510
        end
    },
    ["Plokster"] = {
        ["Title"] = "Plokster",
        ["Get"] = function(_)
            local v511 = {
                ["Text"] = { "Hi." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_311()
                    end
                }
            }
            return v511
        end
    },
    ["Usoapp"] = {
        ["Title"] = "The Strongest God",
        ["Get"] = function(_)
            local v512 = {
                ["Text"] = { "!?" },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_305()
                    end
                }
            }
            return v512
        end
    },
    ["Trevor"] = {
        ["Title"] = "Trevor",
        ["Get"] = function(_)
            local v513 = {
                ["Text"] = { "..." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_319()
                    end
                }
            }
            return v513
        end
    },
    ["LegendarySwordDealer"] = {
        ["Title"] = "Legendary Sword Dealer",
        ["Get"] = function(_)
            local v514 = {
                ["Text"] = { "You found me!" },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_323()
                    end
                }
            }
            return v514
        end
    },
    ["MasterOfEnhancement"] = {
        ["Title"] = "Barista Cousin",
        ["Get"] = function(_)
            local v515 = {
                ["Text"] = { "You found me!" },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_327()
                    end
                }
            }
            return v515
        end
    },
    ["HakiTeacher"] = {
        ["Title"] = "Ability Teacher",
        ["Get"] = function(p_u_516)
            local v517 = {
                ["Text"] = { "Which special ability would you like to learn?" }
            }
            local v518 = {
                ["Label"] = "Air Jump",
                ["Text"] = { "For only <Color=Green>$10,000<Color=/>, I\'ll teach you the ability to jump on the air multiple times!" },
                ["Option1"] = {
                    ["Label"] = "Learn",
                    ["JumpTo"] = function()
                        return v_u_381("Geppo", "Skyjump")
                    end
                },
                ["Option2"] = {
                    ["Label"] = "Return",
                    ["JumpTo"] = function()
                        return p_u_516:Get()
                    end
                }
            }
            v517.Option1 = v518
            local v519 = {
                ["Label"] = "Aura",
                ["Text"] = { "For only <Color=Green>$25,000<Color=/>, I\'ll teach how to enhance your physical attacks and weapons to damage Elemental users. You can also train this ability to unlock its potential! [Hotkey: J]" },
                ["Option1"] = {
                    ["Label"] = "Learn",
                    ["JumpTo"] = function()
                        return v_u_381("Buso", "Enhancement")
                    end
                },
                ["Option2"] = {
                    ["Label"] = "Return",
                    ["JumpTo"] = function()
                        return p_u_516:Get()
                    end
                }
            }
            v517.Option2 = v519
            local v520 = {
                ["Label"] = "Flash Step",
                ["Text"] = { "For only <Color=Green>$100,000<Color=/>, I\'ll teach you how to travel between medium distances extremely fast, as if you were teleporting! [Hotkey: R]" },
                ["Option1"] = {
                    ["Label"] = "Learn",
                    ["JumpTo"] = function()
                        return v_u_381("Soru", "Flash Step")
                    end
                },
                ["Option2"] = {
                    ["Label"] = "Return",
                    ["JumpTo"] = function()
                        return p_u_516:Get()
                    end
                }
            }
            v517.Option3 = v520
            return v517
        end
    },
    ["KenTeacher"] = {
        ["Title"] = "Instinct Teacher",
        ["Get"] = function(_)
            local v521 = {
                ["Text"] = { "..." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_345()
                    end
                }
            }
            return v521
        end
    },
    ["ObservationV2"] = {
        ["Title"] = "Hungry Man",
        ["Get"] = function(_)
            local v522 = {
                ["Text"] = { "Hey." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_351()
                    end
                }
            }
            return v522
        end
    },
    ["BlackLegTeacher"] = {
        ["Title"] = "Dark Step Teacher",
        ["Get"] = function(_)
            local v523 = {
                ["Text"] = { "Yo." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_383()
                    end
                }
            }
            return v523
        end
    },
    ["ElectroTeacher"] = {
        ["Title"] = "Mad Scientist",
        ["Get"] = function(_)
            local v524 = {
                ["Text"] = { "Hmmm... I have spent my years of research to teach every race the powers of Electric." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_385()
                    end
                }
            }
            return v524
        end
    },
    ["FishmanKarateTeacher"] = {
        ["Title"] = "Water Kung-fu Teacher",
        ["Get"] = function(_)
            local v525 = {
                ["Text"] = { "Hello." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_408()
                    end
                }
            }
            return v525
        end
    },
    ["DeathStepTeacher"] = {
        ["Title"] = "Phoeyu, the Reformed",
        ["Get"] = function(_)
            local v526 = {
                ["Text"] = { "hi" },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_391()
                    end
                }
            }
            return v526
        end
    },
    ["GodhumanTeacher"] = {
        ["Title"] = "Ancient Monk",
        ["Get"] = function(_)
            local v527 = {
                ["Text"] = { "Ah." },
                ["Option1"] = {
                    ["Label"] = "Hey",
                    ["JumpTo"] = function()
                        return v_u_403()
                    end
                }
            }
            return v527
        end
    },
    ["LeviathanGate"] = {
        ["Title"] = "Frozen Watcher",
        ["Get"] = function(_)
            local v530 = {
                ["Text"] = { "I\'ve remained watch over this gate for millennia. Prove you have what it takes to face my master." },
                ["Option1"] = {
                    ["Label"] = "Very well",
                    ["JumpTo"] = function()
                        local v528, v529 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("OpenLeviathanGate")
                        if v528 then
                            v_u_58("Positive")
                            return {
                                ["Text"] = { "Very well. You won\'t succeed, but I\'ll open the gate anyways." }
                            }
                        elseif v529 == -3 then
                            v_u_58("Negative")
                            return {
                                ["Text"] = { "There\'s already a crew fighting the leviathan." }
                            }
                        else
                            v_u_58("Negative")
                            return {
                                ["Text"] = { "You need more allies before I can open the gate." }
                            }
                        end
                    end
                }
            }
            return v530
        end
    },
    ["SharkmanTeacher"] = {
        ["Title"] = "Sharkman Teacher",
        ["Get"] = function(_)
            local v531 = {
                ["Text"] = { "Hello!" },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_394()
                    end
                }
            }
            return v531
        end
    },
    ["TalonTeacher"] = {
        ["Title"] = "Uzoth",
        ["Get"] = function(_)
            local v_u_532 = v_u_22:InvokeServer({
                ["NPC"] = "Uzoth",
                ["Command"] = "Speak"
            })
            local v533 = {
                ["Text"] = { "It is I, the legendary Uzoth! What\'s up?" },
                ["Option1"] = {
                    ["Label"] = "Style",
                    ["JumpTo"] = function()
                        return v_u_397()
                    end
                }
            }
            if v_u_532 then
                local function v_u_535()
                    if v_u_532 == "Completed" then
                        return {
                            ["Text"] = { "I have nothing left to teach you. Your Dragon Talon style is fully upgraded." }
                        }
                    end
                    local v534 = v_u_532.Hotkey == "X" and "Ember Annihilation [X]" or (v_u_532.Hotkey == "C" and "Infernal Vortex [C]" or "Talon Lighter [Z]")
                    return {
                        ["Text"] = { string.format(({
                                ["Z"] = "The first skill I can upgrade is <Color=Yellow><%s><Color=/>. When an enemy is low enough, using this ability will result in a special execution. Just give me <Color=Yellow>%ss<Color=/> for my services.",
                                ["X"] = "The next skill I can upgrade is <Color=Yellow><%s><Color=/>. Holding this ability will allow you to ride the projectile. Just give me <Color=Yellow>%ss<Color=/> for my services.",
                                ["C"] = "The last skill I can upgrade is <Color=Yellow><%s><Color=/>. At the start of the ability, nearby enemies will be stunned briefly. Just give me <Color=Yellow>%ss<Color=/> for my services."
                            })[v_u_532.Hotkey], v534, v_u_532.Cost[1].Amount .. " " .. v_u_532.Cost[1].Name) },
                        ["Option1"] = {
                            ["Label"] = "Upgrade",
                            ["JumpTo"] = function()
                                if v_u_22:InvokeServer({
                                    ["NPC"] = "Uzoth",
                                    ["Command"] = "Upgrade"
                                }) then
                                    v_u_58("Positive")
                                    return {
                                        ["Text"] = { "Excellent training." }
                                    }
                                else
                                    v_u_58("Negative")
                                    return {
                                        ["Text"] = { "Come back once you\'ve gathered the materials." }
                                    }
                                end
                            end
                        }
                    }
                end
                v533.Option2 = {
                    ["Label"] = "Upgrade",
                    ["JumpTo"] = function()
                        if v_u_532 == "Completed" or v_u_532.Cost[1].Name ~= "Z" then
                            return v_u_535()
                        end
                        local v536 = {
                            ["Text"] = { "You\'ve done well training your Dragon Talon, but you aren\'t using it to its fullest potential. Want me to show you?" },
                            ["Option1"] = {
                                ["Label"] = "For sure",
                                ["JumpTo"] = v_u_535
                            }
                        }
                        return v536
                    end
                }
            end
            return v533
        end
    },
    ["SanguineTeacher"] = {
        ["Title"] = "Shafi",
        ["Get"] = function(_)
            local v537 = {
                ["Text"] = { "Hey man." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_400()
                    end
                }
            }
            return v537
        end
    },
    ["PreviousHero"] = {
        ["Title"] = "Previous Hero",
        ["Get"] = function(_)
            local v538 = {
                ["Text"] = { "Hmm..." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_406()
                    end
                }
            }
            return v538
        end
    },
    ["ThunderGod"] = {
        ["Title"] = "Thunder God",
        ["Get"] = function(_)
            local v539 = {
                ["Text"] = { "What do you need?" },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_337()
                    end
                }
            }
            return v539
        end
    },
    ["Parlus"] = {
        ["Title"] = "Parlus",
        ["Get"] = function(_)
            local v540 = {
                ["Text"] = { "...? Speak." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_330()
                    end
                }
            }
            return v540
        end
    },
    ["Yoshi"] = {
        ["Title"] = "Yoshi",
        ["Get"] = function(_)
            local v541 = {
                ["Text"] = { "What do you need?" },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_333()
                    end
                }
            }
            return v541
        end
    },
    ["Hasan"] = {
        ["Title"] = "Hasan",
        ["Get"] = function(_)
            local v542 = {
                ["Text"] = { "What y\'all looking for?" },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_340()
                    end
                }
            }
            return v542
        end
    },
    ["FamousPirate"] = {
        ["Title"] = "Crew Captain",
        ["Get"] = function(_)
            local v543 = {
                ["Text"] = { "..." },
                ["Option1"] = {
                    ["Label"] = "Talk",
                    ["JumpTo"] = function()
                        return v_u_314()
                    end
                }
            }
            return v543
        end
    },
    ["GhostPuzzle"] = {
        ["Title"] = "Ghost",
        ["Get"] = function(_)
            local v544 = {
                ["Text"] = { "..." },
                ["Option1"] = {
                    ["Label"] = "Hello?",
                    ["JumpTo"] = function()
                        if workspace.Map["Haunted Castle"]:FindFirstChild("RoomBlock") then
                            return {
                                ["Text"] = { "..." }
                            }
                        end
                        require(game.ReplicatedStorage.Effect).new("BlindCam"):replicate({
                            ["Color"] = Color3.new(0.03, 0.03, 0.03),
                            ["Duration"] = 2,
                            ["Fade"] = 0.25,
                            ["ZIndex"] = -10
                        })
                        require(game.ReplicatedStorage.Util.Sound):Play("Thunder", workspace.CurrentCamera.CFrame.p)
                        wait(0.25)
                        game.ReplicatedStorage.Remotes.CommF_:InvokeServer("GuitarPuzzleProgress", "Ghost")
                        return {
                            ["Text"] = { "..." }
                        }
                    end
                }
            }
            return v544
        end
    },
    ["FruitRemover"] = {
        ["Title"] = "Blox Fruit Remover",
        ["Get"] = function(_)
            local v545 = {
                ["Text"] = { "Hey kid, want to have your Blox Fruit powers removed for only <Color=Green>$50,000<Color=/>? No scam, I promise..." },
                ["Option1"] = {
                    ["Label"] = "Sure",
                    ["JumpTo"] = function()
                        return v_u_377("Beli")
                    end
                },
                ["Option2"] = {
                    ["Label"] = "Shut up",
                    ["Text"] = { "<Color=Red>Heh. Watch your back from now on.<Color=/>" }
                }
            }
            return v545
        end
    },
    ["CDKDoor"] = {
        ["Title"] = "???",
        ["Get"] = function(_)
            if not game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", "Boss") then
                return {
                    ["Text"] = { "..." }
                }
            end
            workspace.Map:WaitForChild("Turtle"):WaitForChild("Cursed"):WaitForChild("Pedestal3"):WaitForChild("ProximityPrompt").Enabled = false
            return {
                ["Text"] = { "The 6 shards of the legendary <Color=Red>Alucard Gem<Color=/> react to each other, forming the gem anew." }
            }
        end
    },
    ["CryptMaster"] = {
        ["Title"] = "Crypt Master",
        ["Get"] = function(_)
            local v546 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "OpenDoor")
            if v546 == "can" then
                local v547 = {
                    ["Text"] = { "Have you seen the entrance behind this building? It feels cursed...", "I think you can handle it, I can open the way for you if you want." },
                    ["Option1"] = {
                        ["Label"] = "Okay",
                        ["JumpTo"] = function()
                            if not game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "OpenDoor", true) then
                                return {
                                    ["Text"] = { "..." }
                                }
                            end
                            workspace.Map.Turtle.Cursed.Breakable:Destroy()
                            v_u_58("Positive")
                            return {
                                ["Text"] = { "It should be open now, good luck in there." }
                            }
                        end
                    }
                }
                return v547
            end
            if v546 ~= "opened" then
                return {
                    ["Text"] = { "Have you seen the entrance behind this building? It feels cursed...", "You\'re not ready to go in there yet." }
                }
            end
            pcall(function()
                workspace.Map.Turtle.Cursed.Breakable:Destroy()
            end)
            v_u_58("Positive")
            return {
                ["Text"] = { "It should be open now, good luck in there." }
            }
        end
    },
    ["CDKScroll"] = function(p_u_548)
        return {
            ["Title"] = (p_u_548 == "Good" and "Tushita" or "Yama") .. " Scroll",
            ["Get"] = function(_)
                local v549 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "Progress", p_u_548)
                local v_u_550 = v549[p_u_548]
                if v549.Good >= 4 and v549.Evil >= 4 then
                    workspace.Map:WaitForChild("Turtle"):WaitForChild("Cursed"):WaitForChild("Pedestal3"):WaitForChild("ProximityPrompt").Enabled = true
                end
                if v549.Good >= 3 and p_u_548 == "Good" then
                    workspace.Map:WaitForChild("Turtle"):WaitForChild("Cursed"):WaitForChild("Pedestal1"):WaitForChild("ProximityPrompt"):SetAttribute("Enabled", false)
                    workspace.Map:WaitForChild("Turtle"):WaitForChild("Cursed"):WaitForChild("Pedestal1"):WaitForChild("ProximityPrompt").Enabled = false
                end
                if v549.Evil >= 3 and p_u_548 == "Evil" then
                    workspace.Map:WaitForChild("Turtle"):WaitForChild("Cursed"):WaitForChild("Pedestal2"):WaitForChild("ProximityPrompt"):SetAttribute("Enabled", false)
                    workspace.Map:WaitForChild("Turtle"):WaitForChild("Cursed"):WaitForChild("Pedestal2"):WaitForChild("ProximityPrompt").Enabled = false
                end
                if v_u_550 == -1 then
                    return {
                        ["Text"] = { "The inscription is too hard to read..." }
                    }
                end
                if v_u_550 == -2 then
                    return {
                        ["Text"] = { "The scroll appears to be blank." }
                    }
                end
                if v_u_550 < -2 then
                    local v551 = (v_u_550 + 2) * -1
                    return p_u_548 == "Evil" and {
                        ["Text"] = { ({ "Pain and Suffering.", "Haze of Misery.", "Fear the Reaper." })[v551] }
                    } or {
                        ["Text"] = { ({ "Dock Legend.", "Sense of Duty.", "Soulless." })[v551] }
                    }
                end
                if v_u_550 >= 3 then
                    return {
                        ["Text"] = { "The scroll bursts into flames and disappears." }
                    }
                end
                local v552 = {
                    ["Text"] = p_u_548 == "Evil" and { "Pain and Suffering.\nHaze of Misery.\nFear the Reaper." } or { "Dock Legend.\nSense of Duty.\nSoulless." },
                    ["Option1"] = {
                        ["Label"] = (v_u_550 == 0 and "First" or (v_u_550 == 1 and "Second" or "Third")) .. " Trial",
                        ["Text"] = {},
                        ["JumpTo"] = function(_)
                            return not game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CDKQuest", "StartTrial", p_u_548) and {
                                ["Text"] = { "..." }
                            } or (p_u_548 == "Evil" and {
                                ["Text"] = { ({ "Pain and Suffering.", "Haze of Misery.", "Fear the Reaper." })[v_u_550 + 1] }
                            } or {
                                ["Text"] = { ({ "Dock Legend.", "Sense of Duty.", "Soulless." })[v_u_550 + 1] }
                            })
                        end
                    }
                }
                return v552
            end
        }
    end,
    ["KilledIceBoss"] = {
        ["Title"] = "Ice Admiral",
        ["Get"] = function(_)
            local v553 = {
                ["Text"] = { "Well, I lost. It happens to the best of us. I\'m assuming you were sent here because of my little encounter with Swan right?" },
                ["Option1"] = {
                    ["Label"] = "Exactly",
                    ["Text"] = {
                        "I cannot say that this is the correct way. Justice changes based on your perspective. But you have to believe me when I tell you I did not break out Swan. On the contrary, I was trying to stop him.",
                        "You see, it seems like my old \'friend\', the Magma Admiral, made a deal with the Dragon Emperor to stage Swan\'s escape when in reality he was just allowed to walk free.",
                        "The Dragon Emperor has a business making artificial blox fruits known, and Swan happened to be in charge of the operation.",
                        "Hence, he threatened my friend with war if he didn\'t free Swan and return him to his home in the Kingdom of Rose. The Magma Admiral decided that it was not worth the casualties so he agreed to free Swan.",
                        "When I found out about this, I tried to stop Swan from going to the second sea, but as it so happens his blox fruit allows him to travel at high speeds through the air using strings.",
                        "If you wanna help bring justice and take down Swan you\'re gonna have to go into the second sea and find him... He will most likely be hiding as he knows that the revolutionary army is trying to find him.",
                        "They want to make him pay for his tyranny now that the marines failed to keep him restrained.",
                        "[Talk to the Detective again.]<AnimateYield=2>"
                    }
                }
            }
            return v553
        end
    },
    ["KilledIndraBoss"] = {
        ["Title"] = "Mental Message",
        ["Get"] = function(_)
            local v554 = {
                ["Text"] = { "<Color=Yellow>You\'ve got mail!<Color=/>\nNew message from: King Red Head AKA mygame43." },
                ["Option1"] = {
                    ["Label"] = "Read",
                    ["Text"] = { "My dear friend,\nThis is a mental message.\nI\'ve been sealed by rip_indra in the third sea. I need your help ASAP, please come save me.\nXOXO, King Red Head AKA mygame43 (Owner)", "[Talk to <Mr. Captain> at <Green Zone>.]<AnimateYield=2>" }
                }
            }
            return v554
        end
    },
    ["SealedKing"] = {
        ["Title"] = "Sealed King",
        ["Get"] = function(_)
            local v555 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Check")
            if v555 == 0 then
                return {
                    ["Text"] = { "Here lies King Red Head... Perhaps one day, he\'ll be released from his mental prison." }
                }
            end
            if v555 == 1 then
                local v556 = {
                    ["Text"] = {
                        "Ah... So you found some of my memory fragments from defeating that monster...",
                        "It also appears that you tapped into a small fraction of his ability to travel through spacetime... A powerful, yet annoying technique from ancient times...",
                        "A long time ago, the Rip Family and the Red Legion clashed many times. In order to fight against their teleportation ability, we had to come up with our very own technique...",
                        "This technique allowed us to forget our limits, however, it wasn\'t easy to learn.",
                        "-his memories start fading away- Please head to the Great Tree, I\'m sure he\'s hiding something within that island..."
                    },
                    ["Option1"] = {
                        ["Label"] = "Yes, admin",
                        ["Text"] = {},
                        ["JumpTo"] = function()
                            return {
                                ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Begin")) }
                            }
                        end
                    }
                }
                return v556
            end
            if v555 == 2 then
                return {
                    ["Text"] = { "Please head to the Great Tree, I\'m sure he\'s hiding something within that island..." }
                }
            end
            if v555 == 3 then
                local v557 = {
                    ["Text"] = { "So it was the <Color=Blue>Temple of Time<Color=/> that I felt.", "That place may hold the key to a greater power, but you must undergo a trial to grab hold of it.", "Powers involving time always work best under the light of a <Color=Blue>full moon<Color=/>." },
                    ["Option1"] = {
                        ["Label"] = "Thank you, admin",
                        ["Text"] = {},
                        ["JumpTo"] = function()
                            return {
                                ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Continue")) }
                            }
                        end
                    }
                }
                return v557
            end
            if v555 == 4 then
                return {
                    ["Text"] = { "That place may hold the key to a greater power, but you must undergo a trial to grab hold of it.", "Powers involving time always work best under the light of a <Color=Blue>full moon<Color=/>." }
                }
            end
            if v555 == 5 then
                return {
                    ["Text"] = { "Good morning bro, I\'m at Temple of Time right now, WSG?" }
                }
            end
        end
    },
    ["FossilExpert"] = {
        ["Title"] = "Fossil Expert",
        ["Get"] = function(_)
            local function v_u_560(p558)
                local v559 = v_u_23:InvokeServer("Check", p558)
                if not v559 then
                    return {
                        ["Text"] = { "..." }
                    }
                end
                v_u_17:Open("NPC", v559.Required, v559.Result, v559.ResultStats)
                game.Players.LocalPlayer.PlayerGui.Craft:GetPropertyChangedSignal("Enabled"):Wait()
                return {
                    ["Text"] = { "..." }
                }
            end
            local function v_u_564()
                local v_u_561 = {
                    { "T-Rex Skull", "TRexSkull" },
                    { "Dino Hood", "DinoHood" }
                }
                local v562 = {
                    ["Text"] = { "Select a recipe." }
                }
                for v_u_563 = 1, #v_u_561 do
                    v562["Option" .. v_u_563] = {
                        ["Label"] = v_u_561[v_u_563][1],
                        ["JumpTo"] = function()
                            return v_u_560(v_u_561[v_u_563][2])
                        end
                    }
                end
                return v562
            end
            local v565 = {
                ["Text"] = { "Digging for fossils, or just wasting my time? If you can bring me the right bones, I might just whip up some prehistoric gear for you." },
                ["Option1"] = {
                    ["Label"] = "Craft",
                    ["JumpTo"] = function()
                        return v_u_564()
                    end
                }
            }
            return v565
        end
    },
    ["SharkHunter"] = {
        ["Title"] = "Shark Hunter",
        ["Get"] = function(_)
            local function v_u_568(p566)
                local v567 = v_u_23:InvokeServer("Check", p566)
                if not v567 then
                    return {
                        ["Text"] = { "..." }
                    }
                end
                v_u_17:Open("NPC", v567.Required, v567.Result, v567.ResultStats)
                game.Players.LocalPlayer.PlayerGui.Craft:GetPropertyChangedSignal("Enabled"):Wait()
                return {
                    ["Text"] = { "..." }
                }
            end
            local function v_u_574()
                local v_u_569 = {
                    { "Tooth Necklace", "ToothNecklace" },
                    { "Terror Jaw", "TerrorJaw" },
                    { "Monster Magnet", "SharkAnchor" }
                }
                local v570 = v_u_23:InvokeServer("PossibleHardcode", "SharkAnchor")
                local v571 = {
                    ["Text"] = { "Select a recipe." }
                }
                for v_u_572 = 1, #v_u_569 do
                    local v_u_573 = v_u_572 ~= #v_u_569 and true or v570
                    v571["Option" .. v_u_572] = {
                        ["Label"] = v_u_573 ~= true and "LOCKED" or v_u_569[v_u_572][1],
                        ["JumpTo"] = function()
                            if v_u_573 == true then
                                return v_u_568(v_u_569[v_u_572][2])
                            end
                            v_u_58("Negative")
                            return {
                                ["Text"] = { "You lack the mastery to create this item. Come back once you\'ve crafted the first two items." }
                            }
                        end
                    }
                end
                return v571
            end
            local v575 = {
                ["Text"] = { "Lookin\' for trouble, or you gonna keep botherin\' me? If you can create these two accessories, I\'ve got something for you." },
                ["Option1"] = {
                    ["Label"] = "Craft",
                    ["JumpTo"] = function()
                        return v_u_574()
                    end
                }
            }
            return v575
        end
    },
    ["BeastHunter"] = {
        ["Title"] = "Beast Hunter",
        ["Get"] = function(_)
            local function v_u_578(p576)
                local v577 = v_u_23:InvokeServer("Check", p576)
                if not v577 then
                    return {
                        ["Text"] = { "..." }
                    }
                end
                v_u_17:Open("NPC", v577.Required, v577.Result, v577.ResultStats)
                game.Players.LocalPlayer.PlayerGui.Craft:GetPropertyChangedSignal("Enabled"):Wait()
                return {
                    ["Text"] = { "..." }
                }
            end
            local function v_u_582()
                local v_u_579 = {
                    { "Leviathan Crown", "LeviathanCrown" },
                    { "Leviathan Shield", "LeviathanShield" },
                    { "Beast Hunter", "LeviathanBoat" }
                }
                local v580 = {
                    ["Text"] = { "Select a recipe." }
                }
                for v_u_581 = 1, #v_u_579 do
                    v580["Option" .. v_u_581] = {
                        ["Label"] = v_u_579[v_u_581][1],
                        ["JumpTo"] = function()
                            return v_u_578(v_u_579[v_u_581][2])
                        end
                    }
                end
                return v580
            end
            local v583 = {
                ["Text"] = { "You seem like someone who knows their way between a batch of wood and a toolkit! Try making these, if you can handle it." },
                ["Option1"] = {
                    ["Label"] = "Craft",
                    ["JumpTo"] = function()
                        return v_u_582()
                    end
                }
            }
            return v583
        end
    },
    ["Scroll"] = {
        ["Title"] = "Dragon Talon Sage",
        ["Get"] = function(_)
            local function v603()
                local v584 = {
                    ["Text"] = { "I can help you with <Color=Purple>item enchantments<Color=/>. Please select a weapon type." }
                }
                local v585 = {
                    ["Label"] = "Sword"
                }
                local v_u_586 = "Sword"
                function v585.JumpTo()
                    local v587 = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
                    if not v587 or v587.ToolTip ~= v_u_586 then
                        for _, v588 in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
                            if v588:IsA("Tool") and v588.ToolTip == v_u_586 or v588.Name == v_u_586 and v588.ToolTip == "JobTool" then
                                v587 = v588
                                break
                            end
                        end
                    end
                    if v587 then
                        local v589
                        if v_u_11.ENCHANT_USES_NEW_SERVICE then
                            v589 = v_u_24:InvokeServer("Check1", v587)
                        else
                            v589 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("EnchantItem", "Check1", v587)
                        end
                        if v589 == "low" then
                            v_u_58("Negative")
                            return {
                                ["Text"] = { "Your <" .. v587.Name .. "> is too weak, it would break if I <Color=Purple>enchanted<Color=/> it. Perhaps try upgrading it first." }
                            }
                        else
                            if v589 == true then
                                local v590 = game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Main").Enchant
                                v590:SetAttribute("CurrentItem", v587.Name)
                                repeat
                                    task.wait()
                                until not v590:GetAttribute("CurrentItem")
                            end
                            return {
                                ["Text"] = { "..." }
                            }
                        end
                    else
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "Where\'s the item? Please equip a " .. v_u_586 .. " first." }
                        }
                    end
                end
                v584.Option1 = v585
                local v591 = {
                    ["Label"] = "Gun"
                }
                local v_u_592 = "Gun"
                function v591.JumpTo()
                    local v593 = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
                    if not v593 or v593.ToolTip ~= v_u_592 then
                        for _, v594 in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
                            if v594:IsA("Tool") and v594.ToolTip == v_u_592 or v594.Name == v_u_592 and v594.ToolTip == "JobTool" then
                                v593 = v594
                                break
                            end
                        end
                    end
                    if v593 then
                        local v595
                        if v_u_11.ENCHANT_USES_NEW_SERVICE then
                            v595 = v_u_24:InvokeServer("Check1", v593)
                        else
                            v595 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("EnchantItem", "Check1", v593)
                        end
                        if v595 == "low" then
                            v_u_58("Negative")
                            return {
                                ["Text"] = { "Your <" .. v593.Name .. "> is too weak, it would break if I <Color=Purple>enchanted<Color=/> it. Perhaps try upgrading it first." }
                            }
                        else
                            if v595 == true then
                                local v596 = game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Main").Enchant
                                v596:SetAttribute("CurrentItem", v593.Name)
                                repeat
                                    task.wait()
                                until not v596:GetAttribute("CurrentItem")
                            end
                            return {
                                ["Text"] = { "..." }
                            }
                        end
                    else
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "Where\'s the item? Please equip a " .. v_u_592 .. " first." }
                        }
                    end
                end
                v584.Option2 = v591
                local v597 = require(game.ReplicatedStorage.JobsReplicated).GetEquippedJobToolOnCharacterOrInBackpack()
                if v597 then
                    local v_u_598 = v597.Name
                    v584.Option3 = {
                        ["Label"] = v_u_598,
                        ["JumpTo"] = function()
                            local v599 = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
                            if not v599 or v599.ToolTip ~= v_u_598 then
                                for _, v600 in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
                                    if v600:IsA("Tool") and v600.ToolTip == v_u_598 or v600.Name == v_u_598 and v600.ToolTip == "JobTool" then
                                        v599 = v600
                                        break
                                    end
                                end
                            end
                            if v599 then
                                local v601
                                if v_u_11.ENCHANT_USES_NEW_SERVICE then
                                    v601 = v_u_24:InvokeServer("Check1", v599)
                                else
                                    v601 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("EnchantItem", "Check1", v599)
                                end
                                if v601 == "low" then
                                    v_u_58("Negative")
                                    return {
                                        ["Text"] = { "Your <" .. v599.Name .. "> is too weak, it would break if I <Color=Purple>enchanted<Color=/> it. Perhaps try upgrading it first." }
                                    }
                                else
                                    if v601 == true then
                                        local v602 = game.Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("Main").Enchant
                                        v602:SetAttribute("CurrentItem", v599.Name)
                                        repeat
                                            task.wait()
                                        until not v602:GetAttribute("CurrentItem")
                                    end
                                    return {
                                        ["Text"] = { "..." }
                                    }
                                end
                            else
                                v_u_58("Negative")
                                return {
                                    ["Text"] = { "Where\'s the item? Please equip a " .. v_u_598 .. " first." }
                                }
                            end
                        end
                    }
                end
                return v584
            end
            local function v_u_606(p604)
                local v605 = v_u_23:InvokeServer("Check", p604)
                if not v605 then
                    return {
                        ["Text"] = { "..." }
                    }
                end
                v_u_17:Open("NPC", v605.Required, v605.Result, v605.ResultStats)
                game.Players.LocalPlayer.PlayerGui.Craft:GetPropertyChangedSignal("Enabled"):Wait()
                return {
                    ["Text"] = { "..." }
                }
            end
            local function v_u_621()
                local v_u_607 = {
                    { "Common", "CommonScroll", "Common Scroll" },
                    { "Rare", "RareScroll", "Rare Scroll" },
                    { "Legendary", "LegendaryScroll", "Legendary Scroll" },
                    { "Mythical", "MythicalScroll", "Mythical Scroll" }
                }
                local v608 = v_u_23:InvokeServer("Progression", "Scroll")
                warn(v608)
                local v_u_609 = {}
                local v610 = {}
                local v611 = #v_u_607 / 2
                __set_list(v610, 1, {"Select a Scroll type. (1/" .. math.ceil(v611) .. ")"})
                v_u_609.Text = v610
                local v612 = #v_u_607 / 2
                local v613 = math.ceil(v612)
                local v614 = v_u_609
                local v615 = 1
                for v_u_616 = 1, #v_u_607 do
                    local v617 = v_u_616 / 2
                    local v618 = math.ceil(v617)
                    local v_u_619 = v608[v_u_607[v_u_616][3]]
                    v614["Option" .. v615] = {
                        ["Label"] = v_u_619 ~= true and "LOCKED" or v_u_607[v_u_616][1],
                        ["JumpTo"] = function()
                            if v_u_619 == true then
                                return v_u_606(v_u_607[v_u_616][2])
                            end
                            v_u_58("Negative")
                            return {
                                ["Text"] = { "You lack the mastery to create this item. Come back once you\'ve crafted " .. v_u_619.Remaining .. " more <Color=Yellow>" .. v_u_619.Item .. "s<Color=/>." }
                            }
                        end
                    }
                    v615 = v615 + 1
                    if v_u_607[v_u_616 + 1] and v615 == 3 then
                        local v_u_620 = {
                            ["Text"] = { "Select a Scroll type. (" .. v618 + 1 .. "/" .. v613 .. ")" }
                        }
                        v614["Option" .. v615] = {
                            ["Label"] = "Next",
                            ["JumpTo"] = function()
                                return v_u_620
                            end
                        }
                        v614 = v_u_620
                        v615 = 1
                    elseif not v_u_607[v_u_616 + 1] then
                        v614["Option" .. v615] = {
                            ["Label"] = "Back",
                            ["JumpTo"] = function()
                                return v_u_609
                            end
                        }
                    end
                end
                return v_u_609
            end
            local v622 = {
                ["Text"] = { "Greetings.. What interests you today?" },
                ["Option1"] = {
                    ["Label"] = "Enchant",
                    ["JumpTo"] = v603
                },
                ["Option2"] = {
                    ["Label"] = "Craft",
                    ["JumpTo"] = function()
                        return v_u_621()
                    end
                }
            }
            if v_u_6.getCurrentRealmDifficultyAsync() >= 3 or (v_u_25:InvokeServer("RECEIVED_COMMON_SCROLL_FROM_SAGE_IN_SEA_1") or not v_u_11.ENCHANT_USES_NEW_SERVICE) then
                return v622
            end
            task.spawn(function()
                v_u_24:InvokeServer("ReceiveScroll")
            end)
            return {
                ["Text"] = { "Don\'t think we\'ve met before. Here, take this <Color=Yellow>Common Scroll<Color=/> I found on the beach earlier.", "Once you\'ve upgraded your weapons, you can enchant them with these scrolls. You can even enchant Fishing Rods!" },
                ["Option1"] = {
                    ["Label"] = "Enchant",
                    ["JumpTo"] = v603
                },
                ["Option2"] = v_u_6.getCurrentRealmDifficultyAsync() > 1 and {
                    ["Label"] = "Craft",
                    ["JumpTo"] = function()
                        return v_u_621()
                    end
                } or nil
            }
        end
    },
    ["Spy"] = {
        ["Title"] = "Spy",
        ["Get"] = function(_)
            local v628 = {
                ["Text"] = { "Hey, curious about the Leviathan?" },
                ["Option1"] = {
                    ["Label"] = "Origin",
                    ["Text"] = {
                        "So you wish to learn more about its origin..? Here\'s what I heard:",
                        "Long ago, the Leviathan began as a tiny whelping born from primordial essence in a world gripped by an eternal winter.",
                        "A millennia passed, and the 10,000-year Solstice\'s radiant energy warmed the planet, breaking the icy grasp of winter.",
                        "Yet, this whelping remained hidden in the ocean\'s darkest depths, honing its frosty abilities amidst other oceanic creatures.",
                        "Now, with the Red King\'s release, it emerges to fulfill a chilling destiny, freezing the once-thawed oceans at the Red King\'s command."
                    }
                },
                ["Option2"] = {
                    ["Label"] = "Clues",
                    ["Text"] = { "" },
                    ["JumpTo"] = function()
                        local v623 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("InfoLeviathan", "1")
                        if v623 == -1 then
                            v_u_58("Negative")
                            return {
                                ["Text"] = { "I don\'t know anything yet." }
                            }
                        end
                        local v_u_624 = {
                            "I haven\'t heard a thing, mate. It\'s quiet as a ghost ship out there.",
                            "Some citizens claim they heard something strange, I doubt it though..",
                            "I heard it\'s been a bit chilly outside. That\'s a bit strange..",
                            "It\'s just downright freezing out! What\'s with these ominous clouds? Something\'s happening..",
                            "The Leviathan is out there! Go find it before it causes more destruction."
                        }
                        local v625 = {
                            ["Text"] = { v_u_624[v623] }
                        }
                        if v623 < 5 then
                            local v627 = {
                                ["Label"] = "Bribe",
                                ["Text"] = { "You\'re itching to know more? I\'ll see what I can do... for an easy <Color=Purple>\198\1461,500<Color=/>." },
                                ["Option1"] = {
                                    ["Label"] = "Say less",
                                    ["Text"] = { "" },
                                    ["JumpTo"] = function()
                                        local v626 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("InfoLeviathan", "2")
                                        if v626 == 0 then
                                            v_u_58("Negative")
                                            return {
                                                ["Text"] = { "[Not enough fragments.]" }
                                            }
                                        else
                                            v_u_58("Positive")
                                            return {
                                                ["Text"] = { "Say less. This is what I\'ve learned:", v_u_624[v626] }
                                            }
                                        end
                                    end
                                }
                            }
                            v625.Option1 = v627
                        end
                        return v625
                    end
                }
            }
            return v628
        end
    },
    ["DracoV4Upgrader"] = {
        ["Title"] = "Red Essence",
        ["Get"] = function(_)
            if not game.Players.LocalPlayer.Character:FindFirstChild("RaceTransformed") then
                return {
                    ["Text"] = { "You have yet to achieve greatness." }
                }
            end
            local v629, v630, v631 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Check", 2)
            return v629 == 1 and {
                ["Text"] = { "So you\'ve awakened.", "Like the other races, it\'s possible to gather energy quicker, but you\'ll need to train first." },
                ["Option1"] = {
                    ["Label"] = "Okay.",
                    ["JumpTo"] = function()
                        return {
                            ["Text"] = { "Come back when you\'ve trained more." }
                        }
                    end
                }
            } or (v629 == 2 and {
                ["Text"] = { "You\'ve been working hard, I can tell.", "I have something you could use to improve your limits.", "I have no need for it, I\'ll sell it to you for <Color=Purple>\198\146" .. v631 .. "<Color=/>." },
                ["Option1"] = {
                    ["Label"] = "Buy",
                    ["JumpTo"] = function()
                        return game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Buy", 2) and {
                            ["Text"] = { "Here you go. This should improve your energy." }
                        } or {
                            ["Text"] = { "You don\'t have enough." }
                        }
                    end
                }
            } or (v629 == 3 and {
                ["Text"] = { "You can still improve. I can help you increase your potential further." },
                ["Option1"] = {
                    ["Label"] = "Teach me.",
                    ["JumpTo"] = function()
                        return {
                            ["Text"] = { "Come back when you\'ve trained more." }
                        }
                    end
                }
            } or (v629 == 4 and {
                ["Text"] = { "You\'ve come a long way.", "As promised, I\'ll upgrade your transformation limit for <Color=Purple>\198\146" .. v631 .. "<Color=/>." },
                ["Option1"] = {
                    ["Label"] = "Buy",
                    ["JumpTo"] = function()
                        return game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Buy", 2) and {
                            ["Text"] = { "Excellent." }
                        } or {
                            ["Text"] = { "You don\'t have enough." }
                        }
                    end
                }
            } or (v629 == 5 and {
                ["Text"] = { "It seems you\'ve made this power your own. I\'ve done all I can for you." }
            } or (v629 == 6 and {
                ["Text"] = { "In order to participate in the next trial, we\'ll have to go through 3 additional training sessions. This will help you last longer transformed.\n<Color=Yellow>Upgrades completed: " .. v630 - 2 .. "/3<Color=/>" },
                ["Option1"] = {
                    ["Label"] = "Teach me.",
                    ["JumpTo"] = function()
                        return {
                            ["Text"] = { "Come back when you\'ve trained more." }
                        }
                    end
                }
            } or (v629 == 7 and {
                ["Text"] = { "You\'re ready for the next upgrade. This will cost you <Color=Purple>\198\146" .. v631 .. "<Color=/>." },
                ["Option1"] = {
                    ["Label"] = "Buy",
                    ["JumpTo"] = function()
                        return game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Buy", 2) and {
                            ["Text"] = { "Perfect." }
                        } or {
                            ["Text"] = { "You don\'t have enough." }
                        }
                    end
                }
            } or (v629 == 8 and {
                ["Text"] = { "It seems that you\'ve mastered the trials. If you\'re interested, I can help you further with <Color=Yellow>" .. 10 - v630 .. "<Color=/> more training sessions." },
                ["Option1"] = {
                    ["Label"] = "Teach me.",
                    ["JumpTo"] = function()
                        return {
                            ["Text"] = { "Come back when you\'ve trained more." }
                        }
                    end
                }
            } or (v629 == 9 and {
                ["Text"] = { "Your race treads a different path to power. I\'m unable to help with this." }
            } or (v629 == 0 and {
                ["Text"] = { "You\'re ready for the next trial." }
            } or {
                ["Text"] = { "You have yet to achieve greatness." }
            })))))))))
        end
    },
    ["RaceV4Upgrader"] = {
        ["Title"] = "Red Head Essence",
        ["Get"] = function(_)
            if not game.Players.LocalPlayer.Character:FindFirstChild("RaceTransformed") then
                return {
                    ["Text"] = { "You have yet to achieve greatness." }
                }
            end
            local v632, v633, v634 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Check")
            return v632 == 1 and {
                ["Text"] = {
                    "So you\'ve awakened that old clock.",
                    "That clock holds an ancient energy, with it you can use a fragment of your race\'s primeval hero\'s powers.",
                    "You can awaken a new form by gathering this energy, though it can be quite difficult.",
                    "There may be a way to gather energy quicker, but you need to train first."
                },
                ["Option1"] = {
                    ["Label"] = "Okay.",
                    ["JumpTo"] = function()
                        return {
                            ["Text"] = { "Come back when you\'ve trained more." }
                        }
                    end
                }
            } or (v632 == 2 and {
                ["Text"] = { "You\'ve been working hard, I can tell.", "I have something you could use to improve your limits, but it will only work for your current race.", "I have no need for it, I\'ll sell it to you for <Color=Purple>\198\146" .. v634 .. "<Color=/>." },
                ["Option1"] = {
                    ["Label"] = "Buy",
                    ["JumpTo"] = function()
                        return game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Buy") and {
                            ["Text"] = { "Here you go. This should fit into the clock." }
                        } or {
                            ["Text"] = { "You don\'t have enough." }
                        }
                    end
                }
            } or (v632 == 3 and {
                ["Text"] = { "You can still improve. Your energy is still unstable, making it hard to hold onto.", "I can help you increase your potential further." },
                ["Option1"] = {
                    ["Label"] = "Teach me.",
                    ["JumpTo"] = function()
                        return {
                            ["Text"] = { "Come back when you\'ve trained more." }
                        }
                    end
                }
            } or (v632 == 4 and {
                ["Text"] = { "You\'ve come a long way.", "As promised, I\'ll upgrade your transformation limit for <Color=Purple>\198\146" .. v634 .. "<Color=/>." },
                ["Option1"] = {
                    ["Label"] = "Buy",
                    ["JumpTo"] = function()
                        return game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Buy") and {
                            ["Text"] = { "Excellent." }
                        } or {
                            ["Text"] = { "You don\'t have enough." }
                        }
                    end
                }
            } or (v632 == 5 and {
                ["Text"] = { "It seems you\'ve made this power your own. I\'ve done all I can for you." }
            } or (v632 == 6 and {
                ["Text"] = { "In order to participate in the next trial, we\'ll have to go through 3 additional training sessions. This will help you last longer transformed.\n<Color=Yellow>Upgrades completed: " .. v633 - 2 .. "/3<Color=/>" },
                ["Option1"] = {
                    ["Label"] = "Teach me.",
                    ["JumpTo"] = function()
                        return {
                            ["Text"] = { "Come back when you\'ve trained more." }
                        }
                    end
                }
            } or (v632 == 7 and {
                ["Text"] = { "You\'re ready for the next upgrade. This will cost you <Color=Purple>\198\146" .. v634 .. "<Color=/>." },
                ["Option1"] = {
                    ["Label"] = "Buy",
                    ["JumpTo"] = function()
                        return game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Buy") and {
                            ["Text"] = { "Perfect." }
                        } or {
                            ["Text"] = { "You don\'t have enough." }
                        }
                    end
                }
            } or (v632 == 8 and {
                ["Text"] = { "It seems that you\'ve mastered the trials. If you\'re interested, I can help you further with <Color=Yellow>" .. 10 - v633 .. "<Color=/> more training sessions." },
                ["Option1"] = {
                    ["Label"] = "Teach me.",
                    ["JumpTo"] = function()
                        return {
                            ["Text"] = { "Come back when you\'ve trained more." }
                        }
                    end
                }
            } or (v632 == 9 and {
                ["Text"] = { "Your race treads a different path to power. I\'m unable to help with this." }
            } or (v632 == 0 and {
                ["Text"] = { "You\'re ready for the next trial." }
            } or {
                ["Text"] = { "You have yet to achieve greatness." }
            })))))))))
        end
    },
    ["Blacksmith"] = {
        ["Title"] = "Blacksmith",
        ["Get"] = function(_)
            local v635 = {
                ["Text"] = { "Hi there, I can <Color=Yellow>upgrade<Color=/> your weapons. Let\'s take a look!" }
            }
            local v636 = {
                ["Label"] = "Sword"
            }
            local v_u_637 = "Sword"
            function v636.JumpTo()
                local v638 = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
                if not v638 or v638.ToolTip ~= v_u_637 then
                    for _, v639 in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
                        if v639:IsA("Tool") and v639.ToolTip == v_u_637 then
                            v638 = v639
                            break
                        end
                    end
                end
                if not v638 then
                    return {
                        ["Text"] = { "Where\'s the item? Please equip a " .. v_u_637 .. " first." }
                    }
                end
                local v640
                if v_u_11.ENCHANT_USES_NEW_SERVICE then
                    v640 = v_u_24:InvokeServer("CheckUpgrades", v638)
                else
                    v640 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeItem", "Check", v638)
                end
                if not v640 then
                    return {
                        ["Text"] = { "Where\'s the item? Please equip a " .. v_u_637 .. " first." }
                    }
                end
                v_u_17:Open("NPC", v640.Required, v640.Result, v640.ResultStats)
                game.Players.LocalPlayer.PlayerGui.Craft:GetPropertyChangedSignal("Enabled"):Wait()
                return {
                    ["Text"] = { "..." }
                }
            end
            v635.Option1 = v636
            local v641 = {
                ["Label"] = "Gun"
            }
            local v_u_642 = "Gun"
            function v641.JumpTo()
                local v643 = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Tool")
                if not v643 or v643.ToolTip ~= v_u_642 then
                    for _, v644 in pairs(game.Players.LocalPlayer.Backpack:GetChildren()) do
                        if v644:IsA("Tool") and v644.ToolTip == v_u_642 then
                            v643 = v644
                            break
                        end
                    end
                end
                if not v643 then
                    return {
                        ["Text"] = { "Where\'s the item? Please equip a " .. v_u_642 .. " first." }
                    }
                end
                local v645
                if v_u_11.ENCHANT_USES_NEW_SERVICE then
                    v645 = v_u_24:InvokeServer("CheckUpgrades", v643)
                else
                    v645 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeItem", "Check", v643)
                end
                if not v645 then
                    return {
                        ["Text"] = { "Where\'s the item? Please equip a " .. v_u_642 .. " first." }
                    }
                end
                v_u_17:Open("NPC", v645.Required, v645.Result, v645.ResultStats)
                game.Players.LocalPlayer.PlayerGui.Craft:GetPropertyChangedSignal("Enabled"):Wait()
                return {
                    ["Text"] = { "..." }
                }
            end
            v635.Option2 = v641
            return v635
        end
    },
    ["TempleTeleport"] = {
        ["Title"] = "Mysterious Force",
        ["Get"] = function(_)
            if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Check") < 2 then
                return {
                    ["Text"] = { "There\'s something here, but you can\'t quite place it." }
                }
            end
            local v646 = {
                ["Text"] = { "You feel a force here... A remnant of the past." },
                ["Option1"] = {
                    ["Label"] = "Use it",
                    ["JumpTo"] = function()
                        if game.ReplicatedStorage.MapStash:FindFirstChild("Temple of Time") then
                            game.ReplicatedStorage.MapStash["Temple of Time"].Parent = workspace.Map
                            game.Players.LocalPlayer.CharacterAdded:Once(function()
                                if not workspace:GetAttribute("RestartingTemple") then
                                    workspace:SetAttribute("RestartingTemple", true)
                                    task.delay(0.1, function()
                                        workspace:SetAttribute("RestartingTemple", nil)
                                    end)
                                    if workspace.Map:FindFirstChild("Temple of Time") then
                                        workspace.Map["Temple of Time"].Parent = game.ReplicatedStorage.MapStash
                                    end
                                end
                            end)
                        end
                        return {
                            ["Text"] = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Teleport") or { "..." }
                        }
                    end
                }
            }
            return v646
        end
    },
    ["TempleTeleportBack"] = {
        ["Title"] = "Mysterious Force",
        ["Get"] = function(_)
            if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "Check") < 2 then
                return {
                    ["Text"] = { "There\'s something here, but you can\'t quite place it." }
                }
            end
            local v647 = {
                ["Text"] = { "You feel a force here..." },
                ["Option1"] = {
                    ["Label"] = "Use it",
                    ["JumpTo"] = function()
                        return {
                            ["Text"] = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("RaceV4Progress", "TeleportBack") or { "..." }
                        }
                    end
                }
            }
            return v647
        end
    },
    ["KilledSpringBoss"] = {
        ["Title"] = "Jeremy",
        ["Get"] = function(_)
            local v648 = {
                ["Text"] = { "Agh... you have defeated me." },
                ["Option1"] = {
                    ["Label"] = "Now speak!",
                    ["Text"] = { "Very well... I was brought into the Swan Pirates family and given the position of Colosseum Director.", "I have been rigging the events so that my fighters always win.", "When you find Master Swan... Tell him I have failed him." }
                }
            }
            return v648
        end
    },
    ["KilledCitizenBoss"] = {
        ["Title"] = "...",
        ["Get"] = function(_)
            local v649 = {
                ["Text"] = { "I\'ve been... defeated. I accept my defeat." },
                ["Option1"] = {
                    ["Label"] = "It\'s normal",
                    ["Text"] = { "You may have been able to defeat me, but you\'re never gonna be able to defeat that man...", "He will avenge me, that man..." }
                }
            }
            return v649
        end
    },
    ["PrisonersThanks"] = {
        ["Title"] = "Prisoners",
        ["Get"] = function(_)
            return {
                ["Text"] = { "<AnimateYield=3>WE ARE FREE AT LAST!", "Please sir, take this helmet as a token of our appreciation." }
            }
        end
    },
    ["CitizenThanks"] = {
        ["Title"] = "Citizen",
        ["Get"] = function(_)
            return {
                ["Text"] = { "Seems that you have found it. Great work!" }
            }
        end
    },
    ["Exploiter"] = {
        ["Title"] = "EXPLOITS DETECTED.",
        ["Get"] = function(p_u_650)
            local v651 = {
                ["Text"] = { "You were caught <Color=Red>EXPLOITING/HACKING<Color=/> and have been punished.<AnimateYield=3> YOUR DATA HAS BEEN <Color=Red>ALTERED<Color=/> BUT NOT RESET. <AnimateYield=3> If you exploit again, you will be <Color=Red>PERMANENTLY BANNED<Color=/> from the game!<AnimateYield=7> " }
            }
            local v652 = {
                ["Label"] = "Portugu\195\170s",
                ["Text"] = { "Voc\195\170 foi pego <Color=Red>TRAPACEANDO<Color=/> e foi punido. SUA DATA FOI <Color=Red>ALTERADA<Color=/> MAS N\195\131O APAGADA. se voc\195\170 trapacear algu\195\169m voc\195\170 ser\195\161 <Color=Red>PERMANENTEMENTE BANIDO<Color=/> do jogo!" },
                ["Option1"] = {
                    ["Label"] = "English",
                    ["JumpTo"] = function()
                        return p_u_650:Get()
                    end
                }
            }
            v651.Option1 = v652
            local v653 = {
                ["Label"] = "Espa\195\177ol",
                ["Text"] = { "Has sido atrapado y castigado por hacer <Color=Red>TRAMPA<Color=/>. SUS DATOS HAN SIDO <Color=Red>ALTERADOS<Color=/> PERO NO BORRADOS. \194\161Si haces trampa nuevamente, ser\195\161s <Color=Red>PERMANENTEMENTE BANEADO<Color=/> del juego!" },
                ["Option1"] = {
                    ["Label"] = "English",
                    ["JumpTo"] = function()
                        return p_u_650:Get()
                    end
                }
            }
            v651.Option2 = v653
            local v654 = {
                ["Label"] = "Thai",
                ["Text"] = { "Unsupported. Please use Google Translate." },
                ["Option1"] = {
                    ["Label"] = "English",
                    ["JumpTo"] = function()
                        return p_u_650:Get()
                    end
                }
            }
            v651.Option3 = v654
            return v651
        end
    }
}
assert(true)
local v_u_656 = "Gift"
local v657 = {
    ["Title"] = "Gift"
}
local v_u_658 = "HolidayGift"
function v657.Get(_)
    local v662 = {
        ["Text"] = { (("What do you wish to do with this %*?<AnimateYield=3>"):format(v_u_656)) },
        ["Option1"] = {
            ["Label"] = v_u_658 == "HolidayGift" and "Open" or "Use",
            ["JumpTo"] = function()
                local v659 = game.Players.LocalPlayer.Character:FindFirstChild("ConsumeEvent", true)
                if not v659 then
                    return {
                        ["Text"] = { (("[You must be holding out the %* to open it.]"):format(v_u_656)) }
                    }
                end
                local v660 = v659:InvokeServer("Use")
                return typeof(v660) == "string" and {
                    ["Text"] = { v660 }
                } or (v660 and {
                    ["Text"] = { (("[Using %*.]"):format(v_u_656)) }
                } or {
                    ["Text"] = { "[An error has occurred. Please try again.]" }
                })
            end
        },
        ["Option2"] = {
            ["Label"] = "Drop",
            ["JumpTo"] = function()
                local v661 = game.Players.LocalPlayer.Character:FindFirstChild("ConsumeEvent", true)
                return v661 and (v661:InvokeServer("Drop") and {
                    ["Text"] = { (("[%* dropped.]"):format(v_u_656)) }
                } or {
                    ["Text"] = { "..." }
                }) or {
                    ["Text"] = { (("[You must be holding out the %* to drop it.]"):format(v_u_656)) }
                }
            end
        },
        ["Option3"] = {
            ["Label"] = "Store",
            ["JumpTo"] = function()
                return game.Players.LocalPlayer.Character:FindFirstChild("ConsumeEvent", true) and (v_u_658 == "HolidayGift" and (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("StoreHolidayGift") and {
                    ["Text"] = { (("[%* stored.]"):format(v_u_656)) }
                } or {
                    ["Text"] = { "[Storage full.]" }
                }) or ((v_u_658 == "Potion" or v_u_658 == "Food") and (v_u_12:RemoteFunction("ConsumablesNetworkRF"):InvokeServer({
                    ["Context"] = "StoreConsumable"
                }) and {
                    ["Text"] = { (("[%* stored.]"):format(v_u_656)) }
                } or {
                    ["Text"] = { "[Storage full.]" }
                }) or {
                    ["Text"] = { "[???]" }
                })) or {
                    ["Text"] = { (("[You must be holding out the %* to store it.]"):format(v_u_656)) }
                }
            end
        }
    }
    return v662
end
v655.HolidayGiftToolActivated = v657
assert(true)
local v_u_663 = "Potion"
local v664 = {
    ["Title"] = "Potion"
}
local v_u_665 = "Potion"
function v664.Get(_)
    local v669 = {
        ["Text"] = { (("What do you wish to do with this %*?<AnimateYield=3>"):format(v_u_663)) },
        ["Option1"] = {
            ["Label"] = v_u_665 == "HolidayGift" and "Open" or "Use",
            ["JumpTo"] = function()
                local v666 = game.Players.LocalPlayer.Character:FindFirstChild("ConsumeEvent", true)
                if not v666 then
                    return {
                        ["Text"] = { (("[You must be holding out the %* to open it.]"):format(v_u_663)) }
                    }
                end
                local v667 = v666:InvokeServer("Use")
                return typeof(v667) == "string" and {
                    ["Text"] = { v667 }
                } or (v667 and {
                    ["Text"] = { (("[Using %*.]"):format(v_u_663)) }
                } or {
                    ["Text"] = { "[An error has occurred. Please try again.]" }
                })
            end
        },
        ["Option2"] = {
            ["Label"] = "Drop",
            ["JumpTo"] = function()
                local v668 = game.Players.LocalPlayer.Character:FindFirstChild("ConsumeEvent", true)
                return v668 and (v668:InvokeServer("Drop") and {
                    ["Text"] = { (("[%* dropped.]"):format(v_u_663)) }
                } or {
                    ["Text"] = { "..." }
                }) or {
                    ["Text"] = { (("[You must be holding out the %* to drop it.]"):format(v_u_663)) }
                }
            end
        },
        ["Option3"] = {
            ["Label"] = "Store",
            ["JumpTo"] = function()
                return game.Players.LocalPlayer.Character:FindFirstChild("ConsumeEvent", true) and (v_u_665 == "HolidayGift" and (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("StoreHolidayGift") and {
                    ["Text"] = { (("[%* stored.]"):format(v_u_663)) }
                } or {
                    ["Text"] = { "[Storage full.]" }
                }) or ((v_u_665 == "Potion" or v_u_665 == "Food") and (v_u_12:RemoteFunction("ConsumablesNetworkRF"):InvokeServer({
                    ["Context"] = "StoreConsumable"
                }) and {
                    ["Text"] = { (("[%* stored.]"):format(v_u_663)) }
                } or {
                    ["Text"] = { "[Storage full.]" }
                }) or {
                    ["Text"] = { "[???]" }
                })) or {
                    ["Text"] = { (("[You must be holding out the %* to store it.]"):format(v_u_663)) }
                }
            end
        }
    }
    return v669
end
v655.PotionToolActivated = v664
assert(true)
local v_u_670 = "Food"
local v671 = {
    ["Title"] = "Food"
}
local v_u_672 = "Food"
function v671.Get(_)
    local v676 = {
        ["Text"] = { (("What do you wish to do with this %*?<AnimateYield=3>"):format(v_u_670)) },
        ["Option1"] = {
            ["Label"] = v_u_672 == "HolidayGift" and "Open" or "Use",
            ["JumpTo"] = function()
                local v673 = game.Players.LocalPlayer.Character:FindFirstChild("ConsumeEvent", true)
                if not v673 then
                    return {
                        ["Text"] = { (("[You must be holding out the %* to open it.]"):format(v_u_670)) }
                    }
                end
                local v674 = v673:InvokeServer("Use")
                return typeof(v674) == "string" and {
                    ["Text"] = { v674 }
                } or (v674 and {
                    ["Text"] = { (("[Using %*.]"):format(v_u_670)) }
                } or {
                    ["Text"] = { "[An error has occurred. Please try again.]" }
                })
            end
        },
        ["Option2"] = {
            ["Label"] = "Drop",
            ["JumpTo"] = function()
                local v675 = game.Players.LocalPlayer.Character:FindFirstChild("ConsumeEvent", true)
                return v675 and (v675:InvokeServer("Drop") and {
                    ["Text"] = { (("[%* dropped.]"):format(v_u_670)) }
                } or {
                    ["Text"] = { "..." }
                }) or {
                    ["Text"] = { (("[You must be holding out the %* to drop it.]"):format(v_u_670)) }
                }
            end
        },
        ["Option3"] = {
            ["Label"] = "Store",
            ["JumpTo"] = function()
                return game.Players.LocalPlayer.Character:FindFirstChild("ConsumeEvent", true) and (v_u_672 == "HolidayGift" and (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("StoreHolidayGift") and {
                    ["Text"] = { (("[%* stored.]"):format(v_u_670)) }
                } or {
                    ["Text"] = { "[Storage full.]" }
                }) or ((v_u_672 == "Potion" or v_u_672 == "Food") and (v_u_12:RemoteFunction("ConsumablesNetworkRF"):InvokeServer({
                    ["Context"] = "StoreConsumable"
                }) and {
                    ["Text"] = { (("[%* stored.]"):format(v_u_670)) }
                } or {
                    ["Text"] = { "[Storage full.]" }
                }) or {
                    ["Text"] = { "[???]" }
                })) or {
                    ["Text"] = { (("[You must be holding out the %* to store it.]"):format(v_u_670)) }
                }
            end
        }
    }
    return v676
end
v655.FoodToolActivated = v671
v655.EatFruit = {
    ["Title"] = "Blox Fruit",
    ["Get"] = function(_)
        local v_u_677 = nil
        local v685 = {
            ["Text"] = { "What do you wish to do with this Blox Fruit?<AnimateYield=3>" },
            ["Option1"] = {
                ["Label"] = "Eat",
                ["JumpTo"] = function()
                    local v_u_678 = game.Players.LocalPlayer.Character:FindFirstChild("EatRemote", true)
                    if not v_u_678 then
                        return {
                            ["Text"] = { "[You must be holding out the Blox Fruit to eat it.]" }
                        }
                    end
                    local function v_u_680()
                        local v679 = v_u_678:InvokeServer()
                        return typeof(v679) == "string" and {
                            ["Text"] = { v679 }
                        } or (v679 and {
                            ["Text"] = { "[Eating Blox Fruit.]" }
                        } or {
                            ["Text"] = { "[An error has occurred. Please try again.]" }
                        })
                    end
                    if game.Players.LocalPlayer.Data.DevilFruit.Value == "" then
                        return v_u_680()
                    end
                    local v681 = {
                        ["Text"] = { (("This will replace your <Color=Yellow><%*><Color=/> with <Color=Yellow><%*><Color=/>. Are you sure?"):format(v_u_9(game.Players.LocalPlayer.Data.DevilFruit.Value), (v_u_9(v_u_678.Parent:GetAttribute("OriginalName"))))) },
                        ["Option1"] = {
                            ["Label"] = "Confirm",
                            ["JumpTo"] = function()
                                return v_u_680()
                            end
                        },
                        ["Option2"] = {
                            ["Label"] = "Cancel",
                            ["JumpTo"] = function()
                                return v_u_677
                            end
                        }
                    }
                    return v681
                end
            },
            ["Option2"] = {
                ["Label"] = "Drop",
                ["JumpTo"] = function()
                    local v682 = game.Players.LocalPlayer.Character:FindFirstChild("EatRemote", true)
                    return v682 and (v682:InvokeServer("Drop") and {
                        ["Text"] = { "[Blox Fruit dropped.]" }
                    } or {
                        ["Text"] = { "[Cannot drop Blox Fruit.]", "[Blox Fruits that were previously stored cannot be dropped.]" }
                    }) or {
                        ["Text"] = { "[You must be holding out the Blox Fruit to drop it.]" }
                    }
                end
            },
            ["Option3"] = {
                ["Label"] = "Store",
                ["JumpTo"] = function()
                    local v683 = game.Players.LocalPlayer.Character:FindFirstChild("EatRemote", true)
                    if not v683 then
                        return {
                            ["Text"] = { "[You must be holding out the Blox Fruit to store it.]" }
                        }
                    end
                    local v684 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("StoreFruit", v683.Parent:GetAttribute("OriginalName"), v683.Parent)
                    return typeof(v684) == "number" and {
                        ["Text"] = { "[Storage full. Would you like to purchase +1 Blox Fruit Storage? Your current capacity is " .. v684 .. " for each Blox Fruit.]" },
                        ["Option1"] = {
                            ["Label"] = "Upgrade",
                            ["JumpTo"] = function()
                                game.ReplicatedStorage.Remotes.CommF_:InvokeServer("buyRobuxShop", "+1 Fruit Storage")
                                return {
                                    ["Text"] = { "..." }
                                }
                            end
                        }
                    } or (v684 and {
                        ["Text"] = { "[Blox Fruit stored.]" }
                    } or {
                        ["Text"] = { "[Storage failed.]" }
                    })
                end
            }
        }
        v_u_677 = v685
        return v_u_677
    end
}
v655.DoghouseSpike = {
    ["Title"] = "Wenlock",
    ["Get"] = function(_)
        local v686 = {
            ["Text"] = { "WOOF WOOF. YO BRO, wanna buy a physical Rocket fruit for <Color=Green>97 Robux<Color=/>? You can trade it to that noob scientist for a Special Microchip." },
            ["Option1"] = {
                ["Label"] = "Sure",
                ["JumpTo"] = function()
                    game.ReplicatedStorage.Remotes.CommF_:InvokeServer("buyRobuxShop", "Physical Rocket Fruit")
                    return {
                        ["Text"] = { "Ayt." }
                    }
                end
            }
        }
        return v686
    end
}
v655.SweetChalice = {
    ["Title"] = "Sweet Crafter",
    ["Get"] = function(_)
        local v688 = {
            ["Text"] = { "You think you can handle the <Color=Red>Dough King<Color=/>?" },
            ["Option1"] = {
                ["Label"] = "Yes",
                ["JumpTo"] = function()
                    local v687 = {
                        ["Text"] = { "Very well. I can exchange a God\'s Chalice and 10 Conjured Cocoa for something worthy of him." },
                        ["Option1"] = {
                            ["Label"] = "Trade",
                            ["JumpTo"] = function()
                                return {
                                    ["Text"] = { game.ReplicatedStorage.Remotes.CommF_:InvokeServer("SweetChaliceNpc") or "..." }
                                }
                            end
                        }
                    }
                    return v687
                end
            }
        }
        return v688
    end
}
v655.CakeScientist = {
    ["Title"] = "Cake Scientist",
    ["Get"] = function(_)
        return v_u_229()
    end
}
v655.CakeSpawner = {
    ["Title"] = "drip_mama",
    ["Get"] = function(_)
        local v691 = {
            ["Text"] = { "..." },
            ["Option1"] = {
                ["Label"] = "Hey",
                ["JumpTo"] = function()
                    local v689 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CakePrinceSpawner", true) or "Error."
                    local v690 = {
                        ["Text"] = { v689 }
                    }
                    if v689:find("open the portal now") then
                        v690.Option1 = {
                            ["Label"] = "Yes",
                            ["JumpTo"] = function()
                                return {
                                    ["Text"] = { game.ReplicatedStorage.Remotes.CommF_:InvokeServer("CakePrinceSpawner") or "Error." }
                                }
                            end
                        }
                    end
                    return v690
                end
            }
        }
        return v691
    end
}
v655.Gravestone = {
    ["Title"] = "Gravestone",
    ["Get"] = function(_)
        local v694 = {
            ["Text"] = { "[You see a gravestone.]" },
            ["Option1"] = {
                ["Label"] = "Try luck",
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("gravestoneEvent", 1)) }
                    }
                end
            },
            ["Option2"] = {
                ["Label"] = "Pray",
                ["JumpTo"] = function()
                    local v692 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("gravestoneEvent", 2)
                    if v692 ~= true then
                        return {
                            ["Text"] = { v692 }
                        }
                    end
                    local v693 = {
                        ["Text"] = { "[Your prayers have been answered!]", "... Would you like to play a game?" },
                        ["Option1"] = {
                            ["Label"] = "Yes",
                            ["JumpTo"] = function()
                                require(game.ReplicatedStorage.Effect).new("BlindCam"):replicate({
                                    ["Color"] = Color3.new(0.03, 0.03, 0.03),
                                    ["Duration"] = 2,
                                    ["Fade"] = 0.25,
                                    ["ZIndex"] = -10
                                })
                                require(game.ReplicatedStorage.Util.Sound):Play("Thunder", workspace.CurrentCamera.CFrame.p)
                                wait(0.25)
                                return {
                                    ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("gravestoneEvent", 2, true)) }
                                }
                            end
                        }
                    }
                    return v693
                end
            }
        }
        return v694
    end
}
v655.SkeletonMachine = {
    ["Title"] = "Weird Machine",
    ["Get"] = function(_)
        local v695 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("soulGuitarBuy", true)
        if v695 then
            return {
                ["Text"] = { v695 }
            }
        end
        local v696 = {
            ["Text"] = { "Would you like to craft <Color=Yellow><Skull Guitar><Color=/> for:\n- 500 Bones\n- 250 Ectoplasm\n- 1 Dark Fragment\nThis will cost you <Color=Purple>\198\1465,000<Color=/>." },
            ["Option1"] = {
                ["Label"] = "Craft",
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { (game.ReplicatedStorage.Remotes.CommF_:InvokeServer("soulGuitarBuy")) }
                    }
                end
            }
        }
        return v696
    end
}
v655.Robotmega = {
    ["Title"] = "robloxmecha",
    ["Get"] = function(_)
        local v697 = {
            ["Text"] = { "say it and say it well" },
            ["Option1"] = {
                ["Label"] = "i say",
                ["JumpTo"] = function()
                    return v_u_374()
                end
            }
        }
        return v697
    end
}
v655.SickScientist = {
    ["Title"] = "Sick Scientist",
    ["Get"] = function(_)
        local v698 = {
            ["Text"] = { "Hey..." },
            ["Option1"] = {
                ["Label"] = "Talk",
                ["JumpTo"] = function()
                    return v_u_221()
                end
            }
        }
        return v698
    end
}
v655.MysteriousScientist = {
    ["Title"] = "Mysterious Scientist",
    ["Get"] = function(p699)
        local v700 = script:FindFirstChild("AdminPanel")
        return v_u_6.getIfCurrentRealmHasTagAsync("IsCelebrationEvent") and {
            ["Text"] = { "Welcome." },
            ["Option1"] = v700 and require(v700).option(p699) or nil
        } or {
            ["Text"] = { "Welcome." },
            ["Option1"] = {
                ["Label"] = "Talk",
                ["JumpTo"] = function()
                    return v_u_211()
                end
            },
            ["Option2"] = v700 and require(v700).option(p699) or nil
        }
    end
}
v655.MysteriousEntity = {
    ["Title"] = "Mysterious Entity",
    ["Get"] = function(_)
        local v701 = {
            ["Text"] = { "<Color=Yellow>Greetings, mortal. What do you seek?<Color=/>" },
            ["Option1"] = {
                ["Label"] = "ASCENSION",
                ["JumpTo"] = function()
                    return v_u_178()
                end
            },
            ["Option2"] = {
                ["Label"] = "Take me back",
                ["JumpTo"] = function()
                    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Awakener", "Teleport") == 1 then
                        v_u_58("Positive")
                        return {
                            ["Text"] = { "<AnimateStyle=Wiggle><Color=Yellow>As you wish.<Color=/><AnimateStyle=/>" }
                        }
                    else
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "[You cannot talk to this NPC.]" }
                        }
                    end
                end
            }
        }
        return v701
    end
}
v655.TitlesSpecialist = {
    ["Title"] = "Titles Specialist (Axiore)",
    ["Get"] = function(_)
        local v702 = {
            ["Text"] = { "Bro, would you like to see your list of titles?" },
            ["Option1"] = {
                ["Label"] = "Sure",
                ["JumpTo"] = function()
                    return v_u_180()
                end
            }
        }
        return v702
    end
}
v655.AwakeningsExpert = {
    ["Title"] = "Awakenings Expert",
    ["Get"] = function(_)
        local v703 = {
            ["Text"] = { "Greetings, is your fruit awakened?" },
            ["Option1"] = {
                ["Label"] = "Talk",
                ["JumpTo"] = function()
                    return v_u_182()
                end
            }
        }
        return v703
    end
}
v655.EnhancementEditor = {
    ["Title"] = "mygame43",
    ["Get"] = function(_)
        local v704 = {
            ["Text"] = { "Hey son, want to change how your Aura ability looks visually? Your original strength will remain the same. <Color=Yellow>You won\'t notice any difference if you still haven\'t unlocked the Aura ability or evolved to any stages.<Color=/>" },
            ["Option1"] = {
                ["Label"] = "Talk",
                ["JumpTo"] = function()
                    return v_u_189()
                end
            }
        }
        return v704
    end
}
v655.rip_indra = {
    ["Title"] = "rip_indra",
    ["Get"] = function(_)
        local v706 = {
            ["Text"] = { "Hi X." },
            ["Option1"] = {
                ["Label"] = "Talk",
                ["JumpTo"] = function()
                    if game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ToggleDarkYoru", "Check") then
                        local v705 = {
                            ["Text"] = { "What do you wish to do with your Dark Blade skin?" },
                            ["Option1"] = {
                                ["Label"] = "Enable",
                                ["JumpTo"] = function()
                                    game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ToggleDarkYoru", "Enable")
                                    v_u_58("Positive")
                                    return {
                                        ["Text"] = { "Alright. It\'s done." }
                                    }
                                end
                            },
                            ["Option2"] = {
                                ["Label"] = "Disable",
                                ["JumpTo"] = function()
                                    game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ToggleDarkYoru", "Disable")
                                    v_u_58("Positive")
                                    return {
                                        ["Text"] = { "Alright. It\'s done." }
                                    }
                                end
                            }
                        }
                        return v705
                    else
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "I\'m busy!" }
                        }
                    end
                end
            }
        }
        return v706
    end
}
v655.Halloween1 = {
    ["Title"] = "Death King",
    ["Get"] = function(_)
        local v707 = {
            ["Text"] = { "Hey, got some bones?" },
            ["Option1"] = {
                ["Label"] = "Yeah",
                ["JumpTo"] = function()
                    return v_u_285(1)
                end
            }
        }
        return v707
    end
}
v655.Xmas1 = {
    ["Title"] = "Magic Elf",
    ["Get"] = function(_)
        local v708 = {
            ["Text"] = { "Welcome to my shop! Ready to make a deal?" },
            ["Option1"] = {
                ["Label"] = "Yeah",
                ["JumpTo"] = function()
                    return v_u_271(1)
                end
            }
        }
        return v708
    end
}
v655.Xmas2 = {
    ["Title"] = "Greedy Elf",
    ["Get"] = function(_)
        local v709 = {
            ["Text"] = { "Yo. Got any candies for me?" },
            ["Option1"] = {
                ["Label"] = "Maybe",
                ["JumpTo"] = function()
                    return v_u_271(2)
                end
            }
        }
        return v709
    end
}
v655.Xmas3 = {
    ["Title"] = "Santa Claws",
    ["Get"] = function(_)
        local v710 = {
            ["Text"] = { "<AnimateStyle=Wiggle><Color=Green>Merry<Color=/> <Color=Red>Christmas!<Color=/><AnimateStyle=/> Are you interested in trading for any of my <Color=Yellow>LIMITED TIME<Color=/> special items?" },
            ["Option1"] = {
                ["Label"] = "Let\'s see",
                ["JumpTo"] = function()
                    return v_u_271(3)
                end
            }
        }
        return v710
    end
}
v655.Xmas4 = {
    ["Title"] = "Cousin Remastered",
    ["Get"] = function(_)
        local v711 = {
            ["Text"] = { "Hi..." },
            ["Option1"] = {
                ["Label"] = "Alright",
                ["JumpTo"] = function()
                    return v_u_271(4)
                end
            }
        }
        return v711
    end
}
v655.CelebrationGacha = {
    ["Title"] = "Party Gacha",
    ["Get"] = function()
        local v712, _, _ = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "CheckCelebration")
        local v713 = v_u_10.commaValue(v712)
        local v_u_714 = require(game.ReplicatedStorage.Modules.Gacha.SharedGachaUtil).getGachaFromBoxName("CelebrationGacha")
        if not v_u_714.ENABLED then
            return {
                ["Text"] = { "..." }
            }
        end
        local v_u_715 = require(game.ReplicatedStorage.Controllers.UI.GachaWindow)
        local v716 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "CheckTimeCelebration")
        if v716 ~= true then
            return {
                ["Text"] = { v716 }
            }
        end
        local v717 = v_u_714.ROLL_COST
        assert(v717)
        local v_u_718 = v_u_714.ROLL_COST.Value
        local v_u_719 = v_u_714.ROLL_COST.Name
        local v721 = {
            ["Text"] = { string.format("You currently have <Color=Orange>%s %s<Color=/>. A roll currently costs <Color=Orange>%s %s<Color=/>.", v713, v_u_719, v_u_718, v_u_719) },
            ["Option1"] = {
                ["Label"] = "Understood",
                ["JumpTo"] = function()
                    local v720 = {
                        ["Name"] = v_u_719,
                        ["Value"] = v_u_718
                    }
                    v_u_715:Open(v_u_714.BOX_NAME, v720)
                    v_u_715:WaitForClose()
                    return {
                        ["Text"] = { "..." }
                    }
                end
            }
        }
        return v721
    end
}
v655.RandomFruitSeller = {
    ["Title"] = "Zioles",
    ["Get"] = function(_)
        local v722 = require(game.ReplicatedStorage.Modules.Gacha.SharedGachaUtil)
        local v723 = v722.getGachaFromWeekName(v722.getCurrentWeekName())
        local v724 = v722.getGachaFromBoxName("F2PXmasGacha25")
        local v725 = v722.getGachaFromBoxName("F2PXmasWeek2Gacha25")
        if not v725.ENABLED then
            v725 = v724
        end
        local v726 = require(game.ReplicatedStorage.Controllers.UI.GachaWindow)
        local v727 = nil
        local v728
        if v723.ENABLED then
            local _, _, v729 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "Check", v723.BOX_NAME)
            if v729 == 0 then
                local v730 = v723.ROLL_COST
                local v731 = assert(v730)
                v726:Open(v723.BOX_NAME, {
                    ["Name"] = v731.Name,
                    ["Value"] = 0
                })
                v726:WaitForClose()
                return {
                    ["Text"] = { "..." }
                }
            end
            v728 = {
                ["Label"] = "Summer Fruit",
                ["JumpTo"] = function()
                    return v_u_260()
                end
            }
        else
            v728 = v725.ENABLED and {
                ["Label"] = "Winter Gacha",
                ["JumpTo"] = function()
                    return v_u_248()
                end
            } or v727
        end
        local v732 = {
            ["Text"] = { "Hello, I\'m <Color=Yellow>Zioles<Color=/>. I sell random physical fruits to people once every 2 hours. Want to buy a Random Fruit?" },
            ["Option1"] = {
                ["Label"] = "Random Fruit",
                ["JumpTo"] = function()
                    return v_u_236()
                end
            },
            ["Option2"] = v728
        }
        local _ = game.Players.LocalPlayer.Data.Level.Value >= 100
        return v732
    end
}
v655.EliteHunter = {
    ["Title"] = "Elite Hunter",
    ["Get"] = function(_)
        local v736 = {
            ["Text"] = { "Aye aye aye, looking for any difficult tasks?" },
            ["Option1"] = {
                ["Label"] = "Yeah",
                ["JumpTo"] = function()
                    local v733, v734 = pcall(function()
                        return game.ReplicatedStorage.Remotes.CommF_:InvokeServer("EliteHunter")
                    end)
                    return {
                        ["Text"] = { not v733 and "[An error has occured. Please try again.]" or v734 }
                    }
                end
            },
            ["Option2"] = {
                ["Label"] = "Progress",
                ["JumpTo"] = function()
                    local v735 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("EliteHunter", "Progress")
                    v_u_58("Explain")
                    return {
                        ["Text"] = { "So far, you have defeated " .. v735 .. " elite enemies for me." }
                    }
                end
            }
        }
        return v736
    end
}
v655.PlayerHunter = {
    ["Title"] = "Player Hunter",
    ["Get"] = function(_)
        local v740 = {
            ["Text"] = { "Yo yo yo, looking for any PvP tasks?" },
            ["Option1"] = {
                ["Label"] = "Yeah",
                ["JumpTo"] = function()
                    local v737, v738 = pcall(function()
                        return game.ReplicatedStorage.Remotes.CommF_:InvokeServer("PlayerHunter")
                    end)
                    return {
                        ["Text"] = { not v737 and "[An error has occured. Please try again.]" or v738 }
                    }
                end
            },
            ["Option2"] = {
                ["Label"] = "Progress",
                ["JumpTo"] = function()
                    local v739 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("PlayerHunter", "Progress")
                    if v739 and (typeof(v739) == "string" and v739:find("public server")) then
                        return {
                            ["Text"] = { v739 }
                        }
                    end
                    v_u_58("Explain")
                    return {
                        ["Text"] = { "So far, you have defeated " .. v739 .. " players for me." }
                    }
                end
            }
        }
        return v740
    end
}
v655.EctoplasmChecker = {
    ["Title"] = "Guashiem",
    ["Get"] = function(_)
        local v742 = {
            ["Text"] = { "Would you like to know how much <Color=Orange>Ectoplasm<Color=/> you have collected?" },
            ["Option1"] = {
                ["Label"] = "Sure",
                ["JumpTo"] = function()
                    local v741 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Ectoplasm", "Check")
                    v_u_58("Explain")
                    return {
                        ["Text"] = { "[You currently have <Color=Orange>" .. (v741 or 0) .. " Ectoplasm<Color=/>.]" }
                    }
                end
            }
        }
        return v742
    end
}
v655.ClockRoomExit = {
    ["Title"] = "???",
    ["Get"] = function(_)
        local v743 = {
            ["Text"] = { "Are you sure you wish to leave? You cannot come back without passing the trials again." },
            ["Option1"] = {
                ["Label"] = "Yes",
                ["JumpTo"] = function()
                    game.ReplicatedStorage.Remotes.CommF_:InvokeServer("ExitClockRoom")
                    return {
                        ["Text"] = { "..." }
                    }
                end
            }
        }
        return v743
    end
}
v655.Ectoplasm1 = {
    ["Title"] = "El Rodolfo",
    ["Get"] = function(_)
        local v744 = {
            ["Text"] = { "...!" },
            ["Option1"] = {
                ["Label"] = "Talk",
                ["JumpTo"] = function()
                    return v_u_292(1)
                end
            }
        }
        return v744
    end
}
v655.Ectoplasm2 = {
    ["Title"] = "El Perro",
    ["Get"] = function(_)
        local v745 = {
            ["Text"] = { "...!" },
            ["Option1"] = {
                ["Label"] = "Talk",
                ["JumpTo"] = function()
                    return v_u_292(2)
                end
            }
        }
        return v745
    end
}
v655.Ectoplasm3 = {
    ["Title"] = "El Admin",
    ["Get"] = function(_)
        local v746 = {
            ["Text"] = { "...!" },
            ["Option1"] = {
                ["Label"] = "Talk",
                ["JumpTo"] = function()
                    return v_u_292(3)
                end
            }
        }
        return v746
    end
}
v655.GhoulGiver = {
    ["Title"] = "Experimic",
    ["Get"] = function(_)
        local v747 = {
            ["Text"] = { "Ahh... Guashiem..." },
            ["Option1"] = {
                ["Label"] = "What?",
                ["JumpTo"] = function()
                    return v_u_292(4)
                end
            }
        }
        return v747
    end
}
v655.junior = {
    ["Title"] = "arlthmetic A.K.A. Junior J. Five",
    ["Get"] = function(_)
        local v748 = {
            ["Text"] = { "here to make a bargain i see.. make yourself at home!" },
            ["Option1"] = {
                ["Label"] = "Talk",
                ["JumpTo"] = function()
                    return v_u_301()
                end
            }
        }
        return v748
    end
}
v655.LoveLetter1 = {
    ["Title"] = "Love Letter",
    ["Get"] = function(_)
        local v749 = {
            ["Text"] = { "\'For: master\'" },
            ["Option1"] = {
                ["Label"] = "Read",
                ["JumpTo"] = function()
                    return v_u_357(1)
                end
            }
        }
        return v749
    end
}
v655.LoveLetter2 = {
    ["Title"] = "Love Letter",
    ["Get"] = function(_)
        local v750 = {
            ["Text"] = { "\'For: master\'" },
            ["Option1"] = {
                ["Label"] = "Read",
                ["JumpTo"] = function()
                    return v_u_357(2)
                end
            }
        }
        return v750
    end
}
v655.LoveLetter3 = {
    ["Title"] = "Love Letter",
    ["Get"] = function(_)
        local v751 = {
            ["Text"] = { "\'For: master\'" },
            ["Option1"] = {
                ["Label"] = "Read",
                ["JumpTo"] = function()
                    return v_u_357(3)
                end
            }
        }
        return v751
    end
}
v655.Indra = {
    ["Title"] = "xindra_tentashun",
    ["Get"] = function(p_u_752)
        local v753 = {
            ["Text"] = { "HI BRO can i have <Color=Red>97<Color=/> <AnimateStyle=Wiggle><Color=Green>robux<Color=/>!<AnimateYield=1><AnimateStyle=/>\n??????<AnimateYield=1>\n" },
            ["Option1"] = {
                ["Label"] = "ye sure bro",
                ["Text"] = { "<AnimateYield=0.3>hahaha", "mentality of child i scammed u like a noob" }
            }
        }
        local v754 = {
            ["Label"] = "say me why",
            ["Text"] = { "i hate you if u say no but if u say ok and u give me we by frien" },
            ["Option1"] = {
                ["Label"] = "for say no",
                ["Text"] = { "for tell bye dont talk me again" }
            }
        }
        local v755 = {
            ["Label"] = "(give nothing)",
            ["Text"] = { "xomg give it well and we are frien im sirius" },
            ["Option1"] = {
                ["Label"] = "(give good)",
                ["JumpTo"] = function()
                    return v_u_363()
                end
            },
            ["Option2"] = {
                ["Label"] = "mm nvm kbye",
                ["Text"] = { "XOMG BRO HOW U DARE \240\159\152\160\240\159\152\160\240\159\152\160" },
                ["Function"] = function()
                    print("rejected quest grrr how u dare")
                end
            }
        }
        v754.Option2 = v755
        v754.Option3 = {
            ["Label"] = "resay",
            ["JumpTo"] = function()
                return p_u_752:Get()
            end
        }
        v753.Option2 = v754
        local v756 = {
            ["Label"] = "ur who idk of u",
            ["Text"] = { "u dont see that why i dont talk u so much now... <AnimateYield=1> kkkk <AnimateYield=0.5> bye i dont never talk u again" },
            ["Option1"] = {
                ["Label"] = "k idc",
                ["Text"] = { "u wild never see me again and im block u" }
            }
        }
        local v757 = {
            ["Label"] = "YO SON WAIT",
            ["Text"] = { "??? what say it fast \240\159\152\160 im in angry during this moment me" }
        }
        local v758 = {
            ["Label"] = "we are homie",
            ["Text"] = { "idc of homie all time u never give me rubox that why i hate u now", "and dont say me homie its finish idk of u", "i doing the countrdown for banning u on roblox nsuns4 and this discrd in 10h" }
        }
        local v759 = {
            ["Label"] = "CANCEL BRO",
            ["Text"] = { "i cant cancel", "nvm cancelet", "d" }
        }
        local v760 = {
            ["Label"] = "can we play",
            ["Text"] = { "im not supossed to play  in this moment im supposed to study", "i have just 10 min im doing something too important homework  of school" }
        }
        local v761 = {
            ["Label"] = "ill pay robux",
            ["Text"] = { "KK IM IN COMING WAIT ME" }
        }
        local v762 = {
            ["Label"] = "...",
            ["Text"] = {
                "For d\'Ay",
                "For say",
                "I can kill all personne",
                "I have a other glich Who click with my mouse"
            }
        }
        local v763 = {
            ["Label"] = "proof it",
            ["Text"] = { "no ur gonna expose to all", "can i say u something??" }
        }
        local v764 = {
            ["Label"] = "say it no shame",
            ["Text"] = {
                "I never believe a person",
                "I am a young son yeah I have a sin",
                "I believe Just my parents and the parents of my wife and my wife it\'s done",
                "One day in highschool I gived 290$to my. Best friend he at used all after he has do like if I gived nothing",
                "When I haved 14 or 15",
                "So one day a unknown has said me do not trust anyone",
                "...",
                "I venged me",
                "2 month later I said him i forgive him",
                "After he has invited me to play in his house",
                "U know what I doing??",
                "A sec",
                "I stole 4 different shoes but one foot each",
                "Of hin",
                "Him",
                "He has never know it\'s me",
                "you know it\'s pissing off when you look for a shoe and you do not find the other foot",
                "I\'m not stupid",
                "I have everything planned"
            },
            ["Option1"] = {
                ["Label"] = "go sleep",
                ["Text"] = { "Kk bye", "\240\159\152\160", "Ur not my dad" }
            }
        }
        v763.Option1 = v764
        v762.Option1 = v763
        v761.Option1 = v762
        v760.Option1 = v761
        v759.Option1 = v760
        v758.Option1 = v759
        v757.Option1 = v758
        v757.Option2 = {
            ["Label"] = "i joke bye",
            ["Text"] = { "kk idk same dont talk at me no more" }
        }
        v756.Option2 = v757
        v756.Option3 = {
            ["Label"] = "dont forgot am master",
            ["Text"] = { "OMG HOW DARE", "xomg shut up im block u im not ur son anymore", "i have a new master he give me all i want" }
        }
        v753.Option3 = v756
        return v753
    end
}
v655.ShipwrightNPC = {
    ["Title"] = "Shipwright Teacher",
    ["Get"] = function(_)
        return v_u_457("Shipwright")
    end
}
v655.HelmsmanNPC = {
    ["Title"] = "Helmsman NPC",
    ["Get"] = function(_)
        return v_u_457("Helmsman")
    end
}
v655.MergeNPC = {
    ["Title"] = "Trinket Expert",
    ["Get"] = function(p_u_765)
        local v770 = {
            ["Text"] = { "I can fuse your Trinkets together to make them more powerful! I\'ve also got some spare Trinkets you can buy." },
            ["Option1"] = {
                ["Label"] = "Fuse",
                ["JumpTo"] = function()
                    pcall(function()
                        game.Players.LocalPlayer.PlayerGui.AccessoryMerge.Open:Fire(false)
                        task.wait(0.5)
                        repeat
                            task.wait(0.1)
                        until #game.Players.LocalPlayer.PlayerGui.AccessoryMerge.ROOT:GetChildren() == 0
                    end)
                    return {
                        ["Text"] = { "..." }
                    }
                end
            },
            ["Option2"] = {
                ["Label"] = "Buy",
                ["JumpTo"] = function()
                    local v769 = {
                        ["Text"] = { "Here\'s the deal... 400 Simulation Data for a random Trinket. Sound good?" },
                        ["Option1"] = {
                            ["Label"] = "Buy",
                            ["JumpTo"] = function(p766)
                                local v767, v768 = v_u_2.Remotes.AccessoryInteract:InvokeServer("d")
                                return not v767 and {
                                    ["Text"] = { v768 == "CantAfford" and "Sorry, you don\'t have enough Simulation Data. No freebies!" or (v768 == "MaxTrinkets" and "You\'ve already got the maximum amount of Trinkets. Scrap some and try again!" or "Sorry, I ran out of boxes. Try again later!") },
                                    ["Option1"] = {
                                        ["Label"] = "Return",
                                        ["JumpTo"] = function()
                                            return p_u_765:Get()
                                        end
                                    }
                                } or p766
                            end
                        }
                    }
                    return v769
                end
            }
        }
        return v770
    end
}
v655.ReforgeNPC = {
    ["Title"] = "Trinket Refiner",
    ["Get"] = function(_)
        local v771 = {
            ["Text"] = { "That merging guy thinks he\'s so cool... Not only can I REFORGE your trinkets, but I can SCRAP them for Simulation Data too! Interested?" },
            ["Option1"] = {
                ["Label"] = "Reforge",
                ["JumpTo"] = function()
                    pcall(function()
                        game.Players.LocalPlayer.PlayerGui.AccessoryMerge.Open:Fire(true)
                        task.wait(0.5)
                        repeat
                            task.wait(0.1)
                        until #game.Players.LocalPlayer.PlayerGui.AccessoryMerge.ROOT:GetChildren() == 0
                    end)
                    return {
                        ["Text"] = { "..." }
                    }
                end
            },
            ["Option2"] = {
                ["Label"] = "Scrap",
                ["JumpTo"] = function()
                    pcall(function()
                        game.Players.LocalPlayer.PlayerGui.AccessoryTrasher.Open:Fire()
                        task.wait(0.5)
                        repeat
                            task.wait(0.1)
                        until #game.Players.LocalPlayer.PlayerGui.AccessoryTrasher.ROOT:GetChildren() == 0
                    end)
                    return {
                        ["Text"] = { "..." }
                    }
                end
            }
        }
        return v771
    end
}
v655.BlueMoonShrine = {
    ["Title"] = "Kitsune Shrine",
    ["Get"] = function(_)
        local v775 = {
            ["Text"] = { "..." },
            ["Option1"] = {
                ["Label"] = "Touch Statue",
                ["JumpTo"] = function()
                    local v772 = v_u_1:GetAttribute("MoonPhase") == 5
                    local v773 = v_u_1:GetAttribute("IsBlueMoon")
                    local v774 = v_u_1:GetAttribute("BlueMoonEnded")
                    if not v772 or v773 then
                        return v774 and {
                            ["Text"] = { "You call to the moon, but the moon doesn\'t answer..." }
                        } or {
                            ["Text"] = { "..." }
                        }
                    end
                    v_u_18:FireServer()
                    return {
                        ["Text"] = { "A blue moon awakens...", "Go forth and collect Azure Embers. Bring them back to me before the Blue Moon fades away, or they will fade with it." }
                    }
                end
            }
        }
        return v775
    end
}
v655.BlueMoonShrinePray = {
    ["Title"] = "Kitsune Shrine",
    ["Get"] = function(_)
        local v776 = {
            ["Text"] = { "Do you offer your Azure Embers to the Shrine?" },
            ["Option1"] = {
                ["Label"] = "Submit",
                ["JumpTo"] = function()
                    return {
                        ["Text"] = { v_u_19:InvokeServer() or "..." }
                    }
                end
            }
        }
        return v776
    end
}
v655.DojoTrainer = {
    ["Title"] = "Dojo Trainer",
    ["Get"] = function(_)
        local v777 = v_u_22:InvokeServer({
            ["NPC"] = "Dojo Trainer",
            ["Command"] = "RequestQuest"
        })
        if v777 then
            local v_u_778 = v777.Quest
            if v_u_778 then
                local v_u_779 = v_u_778.QuestName
                local v790 = {
                    ["Text"] = { "Welcome, young dragon. We have a lot we can teach you here." },
                    ["Option1"] = {
                        ["Label"] = v_u_778.BeltName .. " Belt",
                        ["JumpTo"] = function()
                            local v780 = v_u_778.Progress >= v_u_778.Goal
                            local v781
                            if v_u_778.Description:lower():match("minute") then
                                local v782 = math.floor
                                local _ = string.format
                                local v783 = v782(v_u_778.Goal % 3600 / 60)
                                local v784 = v782(v_u_778.Goal % 60)
                                local v785 = v782(v_u_778.Progress % 3600 / 60)
                                local v786 = v782(v_u_778.Progress % 60)
                                local v787 = (v785 * 60 + v786) / (v783 * 60 + v784) * 100
                                local v788 = math.floor(v787)
                                v781 = string.format("%.f", v788)
                            else
                                v781 = string.format("%.f", v_u_778.Progress / v_u_778.Goal * 100)
                            end
                            local v789 = {
                                ["Text"] = { (("Today\'s teaching focuses on <Color=Yellow>%*<Color=/>. Ponder its meaning and seek clarity. Return when you have unraveled its mystery.\nProgress: %*%%"):format(v_u_779, v781)) }
                            }
                            if v780 then
                                v789.Option1 = {
                                    ["Label"] = "Claim",
                                    ["JumpTo"] = function()
                                        return v_u_22:InvokeServer({
                                            ["NPC"] = "Dojo Trainer",
                                            ["Command"] = "ClaimQuest"
                                        }) and {
                                            ["Text"] = { "Excellent work." }
                                        } or {
                                            ["Text"] = { "..." }
                                        }
                                    end
                                }
                            end
                            return v789
                        end
                    }
                }
                return v790
            end
            if v777.Timeout then
                v_u_58("Negative")
                return {
                    ["Text"] = { "That\'s enough training for today... Come back tomorrow and we can continue." }
                }
            end
            if v777.Completed then
                return {
                    ["Text"] = { "Your training is complete. You\'ve earned your place as a respected member of the dojo." }
                }
            end
        end
        return {
            ["Text"] = { "Make sure you behave yourself. You are not yet one of us, come back once you become proficient with the arts of the Dragon Talon style." }
        }
    end
}
v655.DragonHunter = {
    ["Title"] = "Dragon Hunter",
    ["Get"] = function(_)
        local function v_u_793(p791)
            local v792 = p791 or v_u_12:RemoteFunction("DragonHunter"):InvokeServer({
                ["Context"] = "Check"
            })
            return v792.Text == nil and {
                ["Text"] = { (("<Color=Yellow>Dragon Embers<Color=/> are remnants of a dying flame, brimming with untold power waiting to ignite again... Would you like to find some?%*"):format(v792.CancelQuest and (" <Color=Red>Your <%*> quest will be abandoned!<Color=/>"):format(v792.CancelQuest) or "")) },
                ["Option1"] = {
                    ["Label"] = "Sure",
                    ["JumpTo"] = function()
                        v_u_12:RemoteFunction("DragonHunter"):InvokeServer({
                            ["Context"] = "RequestQuest"
                        })
                        return v_u_793()
                    end
                }
            } or {
                ["Text"] = { v792.Text }
            }
        end
        local function v_u_796(p794)
            local v795 = v_u_23:InvokeServer("Check", p794)
            if not v795 then
                return {
                    ["Text"] = { "..." }
                }
            end
            v_u_17:Open("NPC", v795.Required, v795.Result, v795.ResultStats)
            game.Players.LocalPlayer.PlayerGui.Craft:GetPropertyChangedSignal("Enabled"):Wait()
            return {
                ["Text"] = { "..." }
            }
        end
        local function v_u_801()
            local v_u_797 = {
                { "Dragonheart", "Dragonheart" },
                { "Dragonstorm", "Dragonstorm" },
                { "Volcanic Magnet", "Volcanic Magnet" }
            }
            local v798 = {
                ["Text"] = { "Select a recipe." }
            }
            for v_u_799 = 1, #v_u_797 do
                local v_u_800 = v_u_23:InvokeServer("PossibleHardcode", v_u_797[v_u_799][2])
                v798["Option" .. v_u_799] = {
                    ["Label"] = v_u_800 ~= true and "LOCKED" or v_u_797[v_u_799][1],
                    ["JumpTo"] = function()
                        if v_u_800 == true then
                            return v_u_796(v_u_797[v_u_799][2])
                        end
                        v_u_58("Negative")
                        return {
                            ["Text"] = { "You lack the requirements to craft this item." }
                        }
                    end
                }
            end
            return v798
        end
        local v_u_802 = v_u_12:RemoteFunction("DragonHunter"):InvokeServer({
            ["Context"] = "Check"
        })
        if not v_u_802 then
            return {
                ["Text"] = { "..." }
            }
        end
        if v_u_802 == "Locked" then
            return {
                ["Text"] = { "Listen well, fledgling. I only train those who\'ve grasped the foundations of what this dojo offers. Prove you\'re worthy, or don\'t waste my time." }
            }
        end
        local v809 = {
            ["Text"] = { "Dragons leave behind embers in their tracks. As a hunter, my job is to track them down for us to study." },
            ["Option1"] = {
                ["Label"] = "Hunt",
                ["JumpTo"] = function()
                    return v_u_793(v_u_802)
                end
            },
            ["Option2"] = {
                ["Label"] = "Craft",
                ["JumpTo"] = function()
                    return v_u_801()
                end
            },
            ["Option3"] = {
                ["Label"] = "Gacha",
                ["JumpTo"] = function()
                    local v803 = v_u_802.Skin
                    if v803 and v803.Context == "Purchase" then
                        local v806 = {
                            ["Text"] = { "Looking to change your appearance? I can craft a random <Dragon> skin recipe for you.", "Hand over the following requirements: " .. v_u_68(v803.Purchase).Description },
                            ["Option1"] = {
                                ["Label"] = "Exchange",
                                ["JumpTo"] = function()
                                    local v804, v805 = v_u_12:RemoteFunction("DragonHunter"):InvokeServer({
                                        ["Context"] = "PurchaseRecipe"
                                    })
                                    if v804 then
                                        v_u_58("Positive")
                                        return {
                                            ["Text"] = { "Thanks for your business." }
                                        }
                                    end
                                    if not v805 or v805.Context ~= "Material" then
                                        return {
                                            ["Text"] = { "..." }
                                        }
                                    end
                                    v_u_58("Negative")
                                    return {
                                        ["Text"] = { "[Not enough materials.]" }
                                    }
                                end
                            }
                        }
                        return v806
                    else
                        if v803 then
                            if v803.Context == "Complete" then
                                return {
                                    ["Text"] = { "I don\'t got any more recipes for you." }
                                }
                            end
                            if v803.Context == "Quest" then
                                return {
                                    ["Text"] = { "Prove your worth by completing more quests from the Dojo Trainer." }
                                }
                            end
                            if v803.Context == "Fruit" then
                                v_u_58("Explain")
                                local v807
                                if v803.Fruit then
                                    v807 = { (("[Purchase <Color=Yellow><Dragon><Color=/> or equip <Color=Yellow><%*><Color=/> to access extra rewards.]"):format((v_u_8(v803.Fruit)))) }
                                else
                                    v807 = { (("[Purchase <Color=Yellow><Dragon><Color=/> or equip <Color=Yellow><%*><Color=/> or <Color=Yellow><%*><Color=/> to access extra rewards.]"):format(v_u_8(v_u_7.East), (v_u_8(v_u_7.West)))) }
                                end
                                local v808 = {
                                    ["Text"] = v807,
                                    ["Option1"] = {
                                        ["Label"] = "Purchase",
                                        ["JumpTo"] = function()
                                            game.ReplicatedStorage.Remotes.CommF_:InvokeServer("buyRobuxShop", "Permanent Dragon-Dragon")
                                            return {
                                                ["Text"] = { "..." }
                                            }
                                        end
                                    }
                                }
                                return v808
                            end
                            if v803.Context == "Material" then
                                v_u_58("Negative")
                                return {
                                    ["Text"] = { "[Not enough materials.]" }
                                }
                            end
                        end
                        return {
                            ["Text"] = { "..." }
                        }
                    end
                end
            }
        }
        return v809
    end
}
v655.DragonTamer = {
    ["Title"] = "Dragon Tamer",
    ["Get"] = function(p810)
        return v_u_96(p810, { v_u_7.East, v_u_7.West })
    end
}
v655.SecretSanta = {
    ["Title"] = "Secret Santa",
    ["Get"] = function(_)
        local v_u_811 = { "Great! Go defeat 5 elf enemies near your player level.", "Great! Go destroy 5 magic <Color=Red>red<Color=/> trees.", "Great! Go collect 3 holiday chests." }
        local v812 = {
            ["Label"] = "Meters?",
            ["JumpTo"] = function()
                return {
                    ["Text"] = { "Yes! If you fill up your Holiday Magic Meter, you will receive a Lucky Gift from the countdown event. If everyone fills up the Golden Magic Meter, everyone can participate in a bonus event to earn a bonus Gift." }
                }
            end
        }
        local v816 = {
            ["Label"] = "Quest",
            ["JumpTo"] = function()
                local v813, v814, v_u_815 = v_u_12:RemoteFunction("InteractChristmasNPC"):InvokeServer()
                return v814 and {
                    ["Text"] = { v813 },
                    ["Option1"] = {
                        ["Label"] = "Yes",
                        ["JumpTo"] = function()
                            return {
                                ["Text"] = { v_u_811[v_u_815] }
                            }
                        end
                    }
                } or (v813 == "CompletedAll" and {
                    ["Text"] = { "Thank you for your help! You can now expect to find a Lucky Gift at the end of the countdown.", "This will also help the server to possibly start the bonus gift raid." }
                } or {
                    ["Text"] = { v813 }
                })
            end
        }
        local v817 = v_u_12:RemoteFunction("GetQuestsCompleted"):InvokeServer()
        local v818 = {
            ["Text"] = { (v817 == 1 or v817 == 2) and "Thank you for your help, I\'ve added one light to your holiday magic meter. Would you like to complete another quest?" or "Welcome to The North Pole. If you help me with my quests, I will fill your Holiday Magic Meter. If you complete all 3, you will be helping to fill up the Golden Magic Meter." },
            ["Option1"] = v816
        }
        if v_u_6.getCurrentRealmDifficultyAsync() > 1 then
            v818.Option2 = v812
        end
        return v818
    end
}
v655.BuggyQuest1 = v_u_117("BuggyQuest1")
v655.MarineQuest = v_u_117("MarineQuest")
v655.BanditQuest1 = v_u_117("BanditQuest1")
v655.JungleQuest = v_u_117("JungleQuest", {
    ["NPCName"] = "Adventurer"
})
v655.SnowQuest = v_u_117("SnowQuest")
v655.DesertQuest = v_u_117("DesertQuest")
v655.SkyQuest = v_u_117("SkyQuest")
v655.MarineQuest2 = v_u_117("MarineQuest2")
v655.ColosseumQuest = v_u_117("ColosseumQuest")
v655.PrisonerQuest = v_u_117("PrisonerQuest")
v655.ImpelQuest = v_u_117("ImpelQuest")
v655.MagmaQuest = v_u_117("MagmaQuest")
v655.FishmanQuest = v_u_117("FishmanQuest")
v655.SkyExp1Quest = v_u_117("SkyExp1Quest")
v655.SkyExp2Quest = v_u_117("SkyExp2Quest")
v655.FountainQuest = v_u_117("FountainQuest")
v655.Area1Quest = v_u_117("Area1Quest")
v655.Area2Quest = v_u_117("Area2Quest")
v655.MarineQuest3 = v_u_117("MarineQuest3")
v655.ZombieQuest = v_u_117("ZombieQuest")
v655.SnowMountainQuest = v_u_117("SnowMountainQuest")
v655.IceSideQuest = v_u_117("IceSideQuest")
v655.FireSideQuest = v_u_117("FireSideQuest")
v655.ShipQuest1 = v_u_117("ShipQuest1")
v655.ShipQuest2 = v_u_117("ShipQuest2")
v655.FrostQuest = v_u_117("FrostQuest")
v655.ForgottenQuest = v_u_117("ForgottenQuest")
v655.PiratePortQuest = v_u_117("PiratePortQuest")
v655.DragonCrewQuest = v_u_117("DragonCrewQuest")
v655.VenomCrewQuest = v_u_117("VenomCrewQuest")
v655.MarineTreeIsland = v_u_117("MarineTreeIsland")
v655.DeepForestIsland = v_u_117("DeepForestIsland")
v655.DeepForestIsland2 = v_u_117("DeepForestIsland2")
v655.DeepForestIsland3 = v_u_117("DeepForestIsland3")
v655.HauntedQuest1 = v_u_117("HauntedQuest1")
v655.HauntedQuest2 = v_u_117("HauntedQuest2")
v655.NutsIslandQuest = v_u_117("NutsIslandQuest")
v655.IceCreamIslandQuest = v_u_117("IceCreamIslandQuest")
v655.CakeQuest1 = v_u_117("CakeQuest1")
v655.CakeQuest2 = v_u_117("CakeQuest2")
v655.ChocQuest1 = v_u_117("ChocQuest1")
v655.ChocQuest2 = v_u_117("ChocQuest2")
v655.CandyQuest1 = v_u_117("CandyQuest1")
v655.TikiQuest1 = v_u_117("TikiQuest1")
v655.TikiQuest2 = v_u_117("TikiQuest2")
v655.TikiQuest3 = v_u_117("TikiQuest3")
v655.SubmergedQuest1 = v_u_117("SubmergedQuest1")
v655.SubmergedQuest2 = v_u_117("SubmergedQuest2")
v655.SubmergedQuest3 = v_u_117("SubmergedQuest3")
local v_u_819 = v655
v_u_819.DracoStatue = {
    ["Title"] = "Statue",
    ["Get"] = function(_)
        local v820 = {
            ["Text"] = {
                "The ancient energies are thick in this place. I can use them to upgrade your race, but you\'ll need to gather the energy in one place.",
                "When you\'re ready, the doors will unlock, allowing you to gather relics.",
                "Bring each relic to the top, and place it on an extractor.",
                "When you\'ve collected all the energies, the final door will open for you to leave.",
                "Beware, this place is unstable. The relics can protect you, but they take time to channel the barrier.",
                "Are you ready to begin?"
            },
            ["Option1"] = {
                ["Label"] = "Yes",
                ["JumpTo"] = function()
                    game.ReplicatedStorage.Remotes.DracoTrial:InvokeServer()
                    return {
                        ["Text"] = { "Good luck mortal." }
                    }
                end
            }
        }
        return v820
    end
}
v_u_819.Barista = {
    ["Title"] = "Barista",
    ["Get"] = function(_)
        local v822 = {
            ["Text"] = { "Would you like to view some recipes?" },
            ["Option1"] = {
                ["Label"] = "Sure",
                ["JumpTo"] = function()
                    local v821 = require(game.ReplicatedStorage.Controllers.UI.JuiceWindow)
                    if v821:GetViewableCategories().AnyViewable ~= true then
                        return {
                            ["Text"] = { "Sorry, I have nothing for you." }
                        }
                    end
                    v821:Open({
                        ["Window"] = "First",
                        ["Mode"] = "Bartender"
                    })
                    v821:WaitForClose()
                    return {
                        ["Text"] = { "..." }
                    }
                end
            }
        }
        return v822
    end
}
local v_u_823 = v_u_12:RemoteFunction("InteractDragonQuest")
v_u_819.DragonWizard = {
    ["Title"] = "Dragon Wizard",
    ["Get"] = function(_)
        local v824 = v_u_823:InvokeServer({
            ["NPC"] = "Dragon Wizard",
            ["Command"] = "Speak"
        })
        if v824 then
            if v824.CanTransform or (v824.CanLearnTether or (v824.TetherLearned or v824.AvailableVQuest)) then
                local v825 = nil
                local v826 = {}
                if v824.CanTransform then
                    if v824.CanTransformFree then
                        local v827 = {
                            ["Label"] = "Draco",
                            ["Text"] = { "Would you like to change your race to <Color=Red>Draco<Color=/>?" },
                            ["Option1"] = {
                                ["Label"] = "Yes",
                                ["JumpTo"] = function()
                                    if not v_u_823:InvokeServer({
                                        ["NPC"] = "Dragon Wizard",
                                        ["Command"] = "DragonRace"
                                    }) then
                                        return {
                                            ["Text"] = { "..." }
                                        }
                                    end
                                    v_u_58("Positive")
                                    return {
                                        ["Text"] = { "Race changed to <Color=Yellow>Draco<Color=/>." }
                                    }
                                end
                            }
                        }
                        table.insert(v826, v827)
                    else
                        local v828 = {
                            ["Label"] = "Draco",
                            ["Text"] = { "Would you like to change your race to <Color=Red>Draco<Color=/>? All I need is that egg you\'re holding, do you want to trade me for it?" },
                            ["Option1"] = {
                                ["Label"] = "Trade",
                                ["JumpTo"] = function()
                                    if not v_u_823:InvokeServer({
                                        ["NPC"] = "Dragon Wizard",
                                        ["Command"] = "DragonRace"
                                    }) then
                                        return {
                                            ["Text"] = { "..." }
                                        }
                                    end
                                    v_u_58("Positive")
                                    return {
                                        ["Text"] = { "Race changed to <Color=Yellow>Draco<Color=/>." }
                                    }
                                end
                            }
                        }
                        table.insert(v826, v828)
                    end
                elseif v824.Special then
                    if v824.Special == 2 then
                        table.insert(v826, {
                            ["Label"] = "Next",
                            ["Text"] = { "During times of such chilling weather, the most loyal Draco soldiers are to be tested." }
                        })
                        v825 = "Freezing the island was a great idea! We have protection from the cold in our dojo, but those venom invaders are vulnerable. We will soon take back our lands thanks to you!"
                    else
                        v825 = "It\'s freezing outside. You may take shelter inside the dojo until the storm passes."
                    end
                elseif v824.AvailableVQuest == "V2" then
                    local v829 = {
                        ["Label"] = "Ascension",
                        ["Text"] = { "Very well. You\'ll need to acquire five <Color=Yellow>Fire Flowers<Color=/> to start your ascension." },
                        ["Option1"] = {
                            ["Label"] = "Begin",
                            ["JumpTo"] = function()
                                if not v_u_823:InvokeServer({
                                    ["NPC"] = "Dragon Wizard",
                                    ["Command"] = "Ascension",
                                    ["Action"] = "Begin"
                                }) then
                                    return {
                                        ["Text"] = { "..." }
                                    }
                                end
                                v_u_58("Positive")
                                return {
                                    ["Text"] = { "Good luck." }
                                }
                            end
                        }
                    }
                    table.insert(v826, v829)
                    v825 = "Welcome back, young dragon."
                elseif v824.AvailableVQuest == "V2TurnInReady" then
                    local v830 = {
                        ["Label"] = "Ascension",
                        ["Text"] = { "I see you\'ve gathered the <Color=Yellow>Fire Flowers<Color=/>. I\'ll also need <Color=Green>$1,000,000<Color=/> from you." },
                        ["Option1"] = {
                            ["Label"] = "Complete",
                            ["JumpTo"] = function()
                                if not v_u_823:InvokeServer({
                                    ["NPC"] = "Dragon Wizard",
                                    ["Command"] = "Ascension",
                                    ["Action"] = "Complete"
                                }) then
                                    return {
                                        ["Text"] = { "You don\'t have enough money." }
                                    }
                                end
                                v_u_15:ShakeSustain(v_u_14.Presets.Vibration)
                                task.delay(2, function()
                                    v_u_15:StopSustained(0.25)
                                end)
                                v_u_58("Positive")
                                return {
                                    ["Text"] = { "<AnimateYield=0.5>.<AnimateYield=0.5>.<AnimateYield=0.5>.", "<Color=Red>Draconic<Color=/> power is coursing through you." }
                                }
                            end
                        }
                    }
                    table.insert(v826, v830)
                    v825 = "Welcome back, young dragon."
                elseif v824.AvailableVQuest == "V2InProgress" then
                    v_u_58("Negative")
                    table.insert(v826, {
                        ["Label"] = "Ascension",
                        ["Text"] = { "Head back to me when you\'ve got the <Color=Yellow>Fire Flowers<Color=/>." }
                    })
                    v825 = "Welcome back, young dragon."
                elseif v824.AvailableVQuest == "V3CantStart" then
                    v_u_58("Negative")
                    table.insert(v826, {
                        ["Label"] = "Ascension",
                        ["Text"] = { "You\'re not ready yet." }
                    })
                    v825 = "I don\'t have anything to teach you right now. Come back when you\'re a little stronger."
                elseif v824.AvailableVQuest == "V3" then
                    local v831 = {
                        ["Label"] = "Ascension",
                        ["Text"] = { "This time, you\'ll be defeating a Terrorshark." },
                        ["Option1"] = {
                            ["Label"] = "Begin",
                            ["JumpTo"] = function()
                                if not v_u_823:InvokeServer({
                                    ["NPC"] = "Dragon Wizard",
                                    ["Command"] = "Ascension",
                                    ["Action"] = "Begin"
                                }) then
                                    return {
                                        ["Text"] = { "..." }
                                    }
                                end
                                v_u_58("Positive")
                                return {
                                    ["Text"] = { "Good luck." }
                                }
                            end
                        }
                    }
                    table.insert(v826, v831)
                    v825 = "I\'ve been waiting for you."
                elseif v824.AvailableVQuest == "V3InProgress" then
                    v_u_58("Negative")
                    table.insert(v826, {
                        ["Label"] = "Ascension",
                        ["Text"] = { "Still haven\'t defeated a Terrorshark? I\'ll be waiting here." }
                    })
                    v825 = "Welcome back, young dragon."
                elseif v824.AvailableVQuest == "V3TurnInReady" then
                    local v832 = {
                        ["Label"] = "Ascension",
                        ["Text"] = { "You\'ve finally defeated the Terrorshark? This will cost you <Color=Green>$3,000,000<Color=/>." },
                        ["Option1"] = {
                            ["Label"] = "Complete",
                            ["JumpTo"] = function()
                                if not v_u_823:InvokeServer({
                                    ["NPC"] = "Dragon Wizard",
                                    ["Command"] = "Ascension",
                                    ["Action"] = "Complete"
                                }) then
                                    return {
                                        ["Text"] = { "You don\'t have enough money." }
                                    }
                                end
                                v_u_15:ShakeSustain(v_u_14.Presets.Vibration)
                                task.delay(2, function()
                                    v_u_15:StopSustained(0.25)
                                end)
                                v_u_58("Positive")
                                return {
                                    ["Text"] = { "<AnimateYield=0.5>.<AnimateYield=0.5>.<AnimateYield=0.5>.", "<Color=Red>Draconic<Color=/> power is coursing through you." }
                                }
                            end
                        }
                    }
                    table.insert(v826, v832)
                    v825 = "Welcome back, young dragon."
                elseif v824.TetherLearned and v824.Race ~= "Draco" then
                    v_u_58("Negative")
                    table.insert(v826, {
                        ["Label"] = "Draco",
                        ["Text"] = { "Come back when you have a <Color=Yellow>Dragon Egg<Color=/> for me." }
                    })
                elseif v824.CanLearnTether then
                    local v833 = {
                        ["Label"] = "Dragon Tether",
                        ["Text"] = { "Would you like to learn <Color=Red>Dragon Tether<Color=/>?" },
                        ["Option1"] = {
                            ["Label"] = "Yes",
                            ["JumpTo"] = function()
                                if not v_u_823:InvokeServer({
                                    ["NPC"] = "Dragon Wizard",
                                    ["Command"] = "LearnTether"
                                }) then
                                    return {
                                        {
                                            ["Text"] = "..."
                                        }
                                    }
                                end
                                v_u_15:ShakeSustain(v_u_14.Presets.Vibration)
                                task.delay(2, function()
                                    v_u_15:StopSustained(0.25)
                                end)
                                v_u_58("Positive")
                                return {
                                    ["Text"] = { "<AnimateYield=0.5>.<AnimateYield=0.5>.<AnimateYield=0.5>.", "You\'ve learned <Color=Red>Dragon Tether<Color=/>.", "Now you will be able to collect <Color=Yellow>Dragon Eggs<Color=/> from the Prehistoric Island." }
                                }
                            end
                        }
                    }
                    table.insert(v826, v833)
                end
                local v834 = not v825 and (v824.FoundPrehistoric and not (v824.WantsBlizz or v824.V4)) and "The Draco temple has much knowledge to share with you. A visit to the Prehistoric Island volcano should be very productive for you." or v825
                local v835
                if v834 or not v824.WantsBlizz then
                    v835 = nil
                else
                    v834 = "The wind is chilly.."
                    v835 = "I wonder if there\'s a storm approaching."
                end
                if table.maxn(v826) > 0 then
                    local v836 = {
                        ["Text"] = { v834 or "What do you seek?" }
                    }
                    for v837, v838 in v826 do
                        v836["Option" .. tostring(v837)] = v838
                    end
                    return v836
                elseif v834 or not v824.V4 then
                    local v839 = v834 or "I don\'t have anything to teach you right now. Come back when you\'re a little stronger."
                    return v835 and {
                        ["Text"] = { v839, v835 }
                    } or {
                        ["Text"] = { v839 }
                    }
                else
                    local _, _, v840 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("UpgradeRace", "Check", 2)
                    return v840 and {
                        ["Text"] = { "You have learned everything I know.  However...", "I feel checking the hologram room would prove beneficial." }
                    } or {
                        ["Text"] = { "You have learned everything I know." }
                    }
                end
            else
                v_u_58("Negative")
                return {
                    ["Text"] = { "Young dragon, I only teach students who have finished learning everything which this dojo has to offer." }
                }
            end
        else
            return {
                ["Text"] = { "..." }
            }
        end
    end,
    ["FishTournamentNpc"] = require(game.ReplicatedStorage.Controllers.FishingTournamentClient).FishTournamentNPC()
}
local function v_u_850(p841)
    local v842 = game.ReplicatedStorage.Remotes.SpiritTree
    local v843 = v842:GetAttribute("EventActive")
    v842:GetAttribute("NextStart")
    local v844 = v842:GetAttribute("Faction") == p841
    local v_u_845 = p841 == "Rip" and "<Color=Purple>Rip Family<Color=/>" or "<Color=Red>Red Army<Color=/>"
    local v_u_846 = p841 == "Rip" and "Rip Family" or "Red Army"
    local v848 = {
        ["Label"] = "Change Teams",
        ["JumpTo"] = function()
            v_u_58("Observe")
            local v847 = {
                ["Text"] = { "Ready to join us?" },
                ["Option1"] = {
                    ["Label"] = "Yes",
                    ["JumpTo"] = function()
                        if game.Players.LocalPlayer.Team.Name == v_u_846 then
                            v_u_58("Negative")
                            return {
                                ["Text"] = { "You\'re already one of us." }
                            }
                        else
                            v_u_58("Welcome")
                            return {
                                ["Text"] = { "Welcome to the " .. v_u_845 .. "!" },
                                ["Function"] = function()
                                    game.ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam", v_u_846)
                                end
                            }
                        end
                    end
                }
            }
            return v847
        end
    }
    if v843 then
        if v844 then
            v_u_58("Explain")
            return {
                ["Text"] = { "They\'ve already begun attacking! I can bring you to the island if you wish." },
                ["Option1"] = {
                    ["Label"] = "Teleport",
                    ["JumpTo"] = function()
                        game.ReplicatedStorage.Remotes.SpiritTree:InvokeServer("TeleportToEvent")
                        return false
                    end
                },
                ["Option2"] = v848
            }
        else
            v_u_58("Explain")
            return {
                ["Text"] = { "The battle has already started. The <Color=Yellow>Spirit Tree<Color=/> will be ours." },
                ["Option1"] = v848
            }
        end
    else
        if not v844 then
            v_u_58("Observe")
            return {
                ["Text"] = { "We\'re planning something big. Good luck." },
                ["Option1"] = v848
            }
        end
        local v849 = p841 == "Red" and "<Color=Purple>Rip Family<Color=/>" or "<Color=Red>Red Army<Color=/>"
        if not game.Players.LocalPlayer:GetAttribute("RegisteredSpiritTree") then
            return {
                ["Text"] = { "The " .. v849 .. " is planning an invasion. They\'re trying to destroy our realm by taking our <Color=Yellow>Spirit Tree<Color=/>.", "We need your help defending the island! Can I count on you during the invasion?" },
                ["Option1"] = {
                    ["Label"] = "Yes",
                    ["JumpTo"] = function()
                        v_u_58("Positive")
                        game.ReplicatedStorage.Remotes.SpiritTree:InvokeServer("AttemptRegistration")
                        return {
                            ["Text"] = { "Thanks for agreeing to help. I\'ll bring you to the island when the invasion starts." }
                        }
                    end
                },
                ["Option2"] = v848
            }
        end
        v_u_58("Positive")
        return {
            ["Text"] = { "Thanks for agreeing to help. I\'ll bring you to the island when the invasion starts." },
            ["Option1"] = v848
        }
    end
end
v_u_819.RipRecruiter = {
    ["Title"] = "Rip Family Recruiter",
    ["Get"] = function(_)
        return v_u_850("Rip")
    end
}
v_u_819.RedRecruiter = {
    ["Title"] = "Red Army Recruiter",
    ["Get"] = function(_)
        return v_u_850("Red")
    end
}
v_u_819.HalloweenWitch = {
    ["Title"] = "Witch",
    ["Get"] = function(_)
        local v852 = {
            ["Text"] = { "Ah, a fellow troublemaker! Looking to mix up some throwable potions?" },
            ["Option1"] = {
                ["Label"] = "Yeah!",
                ["JumpTo"] = function()
                    if not v_u_17:IsOpen() then
                        v_u_17:Open("Campfire", {
                            ["Name"] = "HalloweenCauldron",
                            ["GetAttribute"] = function(_, p851)
                                if p851 == "WhitelistedRecipes" then
                                    return "Big Head Elixir, Disguise Elixir, Lava Bomb Elixir, Pumpkin Potion, Suspicious Growth Potion, Monster Mash Elixir"
                                end
                            end
                        })
                    end
                end
            }
        }
        return v852
    end
}
v_u_819.HalloweenGachaDealer = {
    ["Title"] = "Haunted Gacha Dealer",
    ["Get"] = function(_)
        local v865 = {
            ["Text"] = { "Welcome, I\'m the Haunted Gacha Dealer.", "Earn Candy Corn in the first 10 minutes of each hour to roll from my Haunted Gacha." },
            ["Option1"] = {
                ["Label"] = "Continue",
                ["JumpTo"] = function()
                    local v853 = require(game.ReplicatedStorage.Modules.Gacha.SharedGachaUtil)
                    local v854, v855, v856 = game.ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "CheckHalloween25Time")
                    local v857 = "roll"
                    if v855 > 1 then
                        v857 = v857 .. "s"
                    end
                    if v855 <= 0 then
                        return {
                            ["Text"] = { v854 }
                        }
                    end
                    local v_u_858 = v853.getGachaFromBoxName("HalloweenGacha25")
                    local v859 = v_u_858.ROLL_RESET
                    local v860 = ("You can roll %* times per hour. You currently have %* %* remaining."):format(assert(v859).Value, v855, v857)
                    if v856 then
                        v860 = v860 .. " (NoGachaCooldown is true for this user - infinite rolls)"
                    end
                    local v864 = {
                        ["Text"] = { v860 },
                        ["Option1"] = {
                            ["Label"] = "Continue",
                            ["JumpTo"] = function()
                                local v861 = require(game.ReplicatedStorage.Controllers.UI.GachaWindow)
                                local v862 = v_u_858.ROLL_COST
                                local v863 = assert(v862)
                                v861:Open(v_u_858.BOX_NAME, {
                                    ["Name"] = v863.Name,
                                    ["Value"] = v863.Value
                                })
                            end
                        }
                    }
                    return v864
                end
            }
        }
        return v865
    end
}
local v_u_866 = require(game.ReplicatedStorage.Util.InstanceWatch)
v_u_819.DojoHiddenRoom = {
    ["Title"] = "",
    ["Get"] = function(p_u_867)
        local v868 = v_u_866.group("Hydra").ObjectsOfType("IslandModel"):first()
        local v_u_869 = assert(v868, "IslandModel wasn\'t found in Hydra")
        local v870
        if workspace:FindFirstChild("HydraIslandClient") then
            v870 = workspace.HydraIslandClient.RemoteFunction:InvokeServer("Interacted")
        else
            v870 = nil
        end
        if v870 ~= 1 and (v870 ~= 2 and (v870 ~= 3 and v870 ~= 4)) then
            return {
                ["Text"] = { "..." }
            }
        end
        if v870 == 3 then
            v_u_869.Island.SpawnHologram()
            return {
                ["Text"] = { "Your journey is nearing the end. You must complete the final trial." }
            }
        end
        if v870 == 4 then
            local v871 = {
                ["Text"] = { "..." },
                ["Option1"] = {
                    ["Label"] = "Archive",
                    ["JumpTo"] = function()
                        v_u_869.Island.SpawnHologram()
                        return {
                            ["Text"] = { "Your journey is nearing the end. You must complete the final trial." }
                        }
                    end
                },
                ["Option2"] = {
                    ["Label"] = "Training",
                    ["JumpTo"] = function()
                        return v_u_819.DracoV4Upgrader.Get(p_u_867)
                    end
                }
            }
            return v871
        end
    end
}
v_u_819.PlayAction = v_u_58
return v_u_819
