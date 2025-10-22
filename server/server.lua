local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = nil
L1_1 = nil
function L2_1()
  local L0_2, L1_2
  L0_2 = GetResourceState
  L1_2 = Config
  L1_2 = L1_2.Framework
  L1_2 = L1_2.esx
  L1_2 = L1_2.ResourceName
  L0_2 = L0_2(L1_2)
  if "started" == L0_2 then
    L0_2 = exports
    L1_2 = Config
    L1_2 = L1_2.Framework
    L1_2 = L1_2.esx
    L1_2 = L1_2.ResourceName
    L0_2 = L0_2[L1_2]
    L1_2 = L0_2
    L0_2 = L0_2.getSharedObject
    L0_2 = L0_2(L1_2)
    L0_1 = L0_2
    L0_2 = "esx"
    L1_1 = L0_2
  else
    L0_2 = GetResourceState
    L1_2 = Config
    L1_2 = L1_2.Framework
    L1_2 = L1_2.qbx
    L1_2 = L1_2.ResourceName
    L0_2 = L0_2(L1_2)
    if "started" == L0_2 then
      L0_2 = exports
      L1_2 = Config
      L1_2 = L1_2.Framework
      L1_2 = L1_2.qbx
      L1_2 = L1_2.ResourceName
      L0_2 = L0_2[L1_2]
      L0_1 = L0_2
      L0_2 = "qbx"
      L1_1 = L0_2
    else
      L0_2 = GetResourceState
      L1_2 = Config
      L1_2 = L1_2.Framework
      L1_2 = L1_2.qb
      L1_2 = L1_2.ResourceName
      L0_2 = L0_2(L1_2)
      if "started" == L0_2 then
        L0_2 = exports
        L1_2 = Config
        L1_2 = L1_2.Framework
        L1_2 = L1_2.qb
        L1_2 = L1_2.ResourceName
        L0_2 = L0_2[L1_2]
        L1_2 = L0_2
        L0_2 = L0_2.GetCoreObject
        L0_2 = L0_2(L1_2)
        L0_1 = L0_2
        L0_2 = "qb"
        L1_1 = L0_2
      end
    end
  end
end
L3_1 = CreateThread
L4_1 = L2_1
L3_1(L4_1)
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = GetPlayerIdentifiers
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = pairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = string
    L9_2 = L9_2.find
    L10_2 = L8_2
    L11_2 = A1_2
    L12_2 = ":"
    L11_2 = L11_2 .. L12_2
    L9_2 = L9_2(L10_2, L11_2)
    if L9_2 then
      return L8_2
    end
  end
  L3_2 = "Not Found"
  return L3_2
end
function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = Config
  L4_2 = L4_2.Logs
  if L4_2 then
    L4_2 = Config
    L4_2 = L4_2.Logs
    L4_2 = L4_2.enable
    if L4_2 then
      L4_2 = Config
      L4_2 = L4_2.Logs
      L4_2 = L4_2.webhook
      if L4_2 then
        L4_2 = Config
        L4_2 = L4_2.Logs
        L4_2 = L4_2.webhook
        if "" ~= L4_2 then
          goto lbl_21
        end
      end
    end
  end
  do return end
  ::lbl_21::
  L4_2 = {}
  L5_2 = {}
  L5_2.color = A0_2
  L6_2 = "**"
  L7_2 = A1_2
  L8_2 = "**"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2.title = L6_2
  L5_2.description = A2_2
  L6_2 = {}
  L6_2.text = A3_2
  L5_2.footer = L6_2
  L4_2[1] = L5_2
  L5_2 = PerformHttpRequest
  L6_2 = Config
  L6_2 = L6_2.Logs
  L6_2 = L6_2.webhook
  function L7_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3
    L3_3 = Config
    L3_3 = L3_3.Debug
    if L3_3 then
      L3_3 = print
      L4_3 = "[devkit_bodybag] Discord Webhook ERR:"
      L5_3 = A0_3
      L3_3(L4_3, L5_3)
    end
  end
  L8_2 = "POST"
  L9_2 = json
  L9_2 = L9_2.encode
  L10_2 = {}
  L10_2.username = A1_2
  L10_2.embeds = L4_2
  L9_2 = L9_2(L10_2)
  L10_2 = {}
  L10_2["Content-Type"] = "application/json"
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
end
L5_1 = RegisterServerEvent
L6_1 = "devkit_bodybag:Server:Broadcast"
L5_1(L6_1)
L5_1 = AddEventHandler
L6_1 = "devkit_bodybag:Server:Broadcast"
function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = TriggerClientEvent
  L5_2 = "devkit_bodybag:Client:Broadcast"
  L6_2 = -1
  L7_2 = A0_2
  L8_2 = A1_2
  L9_2 = A2_2
  L10_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
end
L5_1(L6_1, L7_1)
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L1_1
  if "esx" == L1_2 then
    L1_2 = L0_1.GetPlayerFromId
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    if L1_2 then
      L2_2 = L1_2.getGroup
      L2_2 = L2_2()
      if L2_2 then
        L3_2 = ipairs
        L4_2 = Config
        L4_2 = L4_2.AdminGroups
        L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
        for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
          L9_2 = string
          L9_2 = L9_2.lower
          L10_2 = L2_2
          L9_2 = L9_2(L10_2)
          L10_2 = string
          L10_2 = L10_2.lower
          L11_2 = L8_2
          L10_2 = L10_2(L11_2)
          if L9_2 == L10_2 then
            L9_2 = true
            return L9_2
          end
        end
      end
    end
  else
    L1_2 = L1_1
    if "qbx" ~= L1_2 then
      L1_2 = L1_1
      if "qb" ~= L1_2 then
        goto lbl_57
      end
    end
    L1_2 = ipairs
    L2_2 = Config
    L2_2 = L2_2.AdminGroups
    L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
    for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
      L7_2 = L0_1.Functions
      L7_2 = L7_2.HasPermission
      L8_2 = A0_2
      L9_2 = L6_2
      L7_2 = L7_2(L8_2, L9_2)
      if L7_2 then
        L7_2 = true
        return L7_2
      end
    end
  end
  ::lbl_57::
  L1_2 = false
  return L1_2
end
function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2
  if not A0_2 or not A1_2 then
    L3_2 = Config
    L3_2 = L3_2.Debug
    if L3_2 then
      L3_2 = print
      L4_2 = "[devkit_bodybag] Invalid parameters in removePlayerAndAssets"
      L3_2(L4_2)
    end
    L3_2 = false
    return L3_2
  end
  L3_2 = GetPlayerName
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = GetPlayerEndpoint
    L4_2 = A0_2
    L3_2 = L3_2(L4_2)
    if nil ~= L3_2 then
      goto lbl_33
    end
  end
  L3_2 = Config
  L3_2 = L3_2.Debug
  if L3_2 then
    L3_2 = print
    L4_2 = "[devkit_bodybag] Invalid source player in removePlayerAndAssets"
    L3_2(L4_2)
  end
  L3_2 = false
  do return L3_2 end
  ::lbl_33::
  L3_2 = GetPlayerName
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = Config
    L3_2 = L3_2.Debug
    if L3_2 then
      L3_2 = print
      L4_2 = "[devkit_bodybag] Invalid target player in removePlayerAndAssets"
      L3_2(L4_2)
    end
    L3_2 = false
    return L3_2
  end
  if A0_2 == A1_2 then
    L3_2 = Config
    L3_2 = L3_2.Debug
    if L3_2 then
      L3_2 = print
      L4_2 = "[devkit_bodybag] Source cannot target themselves"
      L3_2(L4_2)
    end
    L3_2 = false
    return L3_2
  end
  L3_2 = os
  L3_2 = L3_2.date
  L4_2 = "%Y-%m-%d %H:%M:%S"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_1
  L5_2 = A0_2
  L6_2 = "steam"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L3_1
  L6_2 = A0_2
  L7_2 = "discord"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_1
  L7_2 = A0_2
  L8_2 = "license"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L3_1
  L8_2 = A1_2
  L9_2 = "steam"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L3_1
  L9_2 = A1_2
  L10_2 = "discord"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L3_1
  L10_2 = A1_2
  L11_2 = "license"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = "Unknown"
  L11_2 = "Unknown"
  L12_2 = nil
  L13_2 = nil
  L14_2 = nil
  L15_2 = nil
  L16_2 = nil
  if "bury" == A2_2 then
    L12_2 = "Bury Logs"
    L13_2 = "Bury Logs"
    L14_2 = "**Burying a Player**"
    L15_2 = "Your character has been buried."
    L16_2 = 65280
  elseif "dump" == A2_2 then
    L12_2 = "Dump Logs"
    L13_2 = "Dump Logs"
    L14_2 = "**Dumping a Player**"
    L15_2 = "Your character has been killed."
    L16_2 = 12370112
  else
    L12_2 = "CK Logs"
    L13_2 = "CK Logs"
    L14_2 = "**Character Kill**"
    L15_2 = "You have been CKed."
    L16_2 = 16711680
  end
  L17_2 = nil
  L18_2 = L1_1
  if "esx" == L18_2 then
    L18_2 = L0_1.GetPlayerFromId
    L19_2 = A0_2
    L18_2 = L18_2(L19_2)
    L19_2 = L0_1.GetPlayerFromId
    L20_2 = A1_2
    L19_2 = L19_2(L20_2)
    L17_2 = L19_2
    if L18_2 then
      L19_2 = L18_2.get
      L20_2 = "firstName"
      L19_2 = L19_2(L20_2)
      if not L19_2 then
        L19_2 = L18_2.get
        L20_2 = "firstname"
        L19_2 = L19_2(L20_2)
      end
      L20_2 = L18_2.get
      L21_2 = "lastName"
      L20_2 = L20_2(L21_2)
      if not L20_2 then
        L20_2 = L18_2.get
        L21_2 = "lastname"
        L20_2 = L20_2(L21_2)
      end
      if L19_2 and L20_2 then
        L21_2 = L19_2
        L22_2 = " "
        L23_2 = L20_2
        L21_2 = L21_2 .. L22_2 .. L23_2
        L10_2 = L21_2
      else
        L21_2 = L18_2.getName
        L21_2 = L21_2()
        L10_2 = L21_2
      end
    end
    if L17_2 then
      L19_2 = L17_2.get
      L20_2 = "firstName"
      L19_2 = L19_2(L20_2)
      if not L19_2 then
        L19_2 = L17_2.get
        L20_2 = "firstname"
        L19_2 = L19_2(L20_2)
      end
      L20_2 = L17_2.get
      L21_2 = "lastName"
      L20_2 = L20_2(L21_2)
      if not L20_2 then
        L20_2 = L17_2.get
        L21_2 = "lastname"
        L20_2 = L20_2(L21_2)
      end
      if L19_2 and L20_2 then
        L21_2 = L19_2
        L22_2 = " "
        L23_2 = L20_2
        L21_2 = L21_2 .. L22_2 .. L23_2
        L11_2 = L21_2
      else
        L21_2 = L17_2.getName
        L21_2 = L21_2()
        L11_2 = L21_2
      end
    end
  else
    L18_2 = L1_1
    if "qbx" ~= L18_2 then
      L18_2 = L1_1
      if "qb" ~= L18_2 then
        goto lbl_243
      end
    end
    L18_2 = L0_1.Functions
    L18_2 = L18_2.GetPlayer
    L19_2 = A0_2
    L18_2 = L18_2(L19_2)
    L19_2 = L0_1.Functions
    L19_2 = L19_2.GetPlayer
    L20_2 = A1_2
    L19_2 = L19_2(L20_2)
    L17_2 = L19_2
    if L18_2 then
      L19_2 = L18_2.PlayerData
      if L19_2 then
        L19_2 = L18_2.PlayerData
        L19_2 = L19_2.charinfo
        if L19_2 then
          L19_2 = L18_2.PlayerData
          L19_2 = L19_2.charinfo
          L20_2 = L19_2.firstname
          if not L20_2 then
            L20_2 = "Unknown"
          end
          L21_2 = " "
          L22_2 = L19_2.lastname
          if not L22_2 then
            L22_2 = "Unknown"
          end
          L20_2 = L20_2 .. L21_2 .. L22_2
          L10_2 = L20_2
        end
      end
    end
    if L17_2 then
      L19_2 = L17_2.PlayerData
      if L19_2 then
        L19_2 = L17_2.PlayerData
        L19_2 = L19_2.charinfo
        if L19_2 then
          L19_2 = L17_2.PlayerData
          L19_2 = L19_2.charinfo
          L20_2 = L19_2.firstname
          if not L20_2 then
            L20_2 = "Unknown"
          end
          L21_2 = " "
          L22_2 = L19_2.lastname
          if not L22_2 then
            L22_2 = "Unknown"
          end
          L20_2 = L20_2 .. L21_2 .. L22_2
          L11_2 = L20_2
        end
      end
    end
  end
  ::lbl_243::
  if not L17_2 then
    return
  end
  L18_2 = nil
  L19_2 = nil
  L20_2 = L1_1
  if "esx" == L20_2 then
    L20_2 = L17_2.getIdentifier
    L20_2 = L20_2()
    L18_2 = L20_2
  else
    L20_2 = L1_1
    if "qbx" ~= L20_2 then
      L20_2 = L1_1
      if "qb" ~= L20_2 then
        goto lbl_265
      end
    end
    L20_2 = L17_2.PlayerData
    L19_2 = L20_2 or L19_2
    if L20_2 then
      L20_2 = L17_2.PlayerData
      L19_2 = L20_2.citizenid
    end
  end
  ::lbl_265::
  L20_2 = string
  L20_2 = L20_2.format
  L21_2 = [[
%s

]]
  L22_2 = [[
Player (Character): **%s**
Steam: %s
Discord: %s
License: %s

]]
  L23_2 = [[
Victim (Character): **%s**
Steam: %s
Discord: %s
License: %s

]]
  L24_2 = "Time: **%s**"
  L21_2 = L21_2 .. L22_2 .. L23_2 .. L24_2
  L22_2 = L14_2
  L23_2 = L10_2
  L24_2 = L4_2
  L25_2 = L5_2
  L26_2 = L6_2
  L27_2 = L11_2
  L28_2 = L7_2
  L29_2 = L8_2
  L30_2 = L9_2
  L31_2 = L3_2
  L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2)
  L21_2 = L4_1
  L22_2 = L16_2
  L23_2 = L12_2
  L24_2 = L20_2
  L25_2 = L13_2
  L21_2(L22_2, L23_2, L24_2, L25_2)
  L21_2 = TriggerEvent
  L22_2 = "devkit_bodybag:Server:Broadcast"
  L23_2 = Config
  L23_2 = L23_2.FuneralAnnouncementTitle
  L24_2 = "Unfortunately, we have lost "
  L25_2 = L11_2
  L24_2 = L24_2 .. L25_2
  L25_2 = Config
  L25_2 = L25_2.FuneralAnnouncementBottomMessage
  L26_2 = Config
  L26_2 = L26_2.FuneralAnnouncementTime
  L21_2(L22_2, L23_2, L24_2, L25_2, L26_2)
  L21_2 = DropPlayer
  L22_2 = A1_2
  L23_2 = L15_2
  L21_2(L22_2, L23_2)
  L20_2 = L1_1
  if "esx" == L20_2 and L18_2 then
    L20_2 = Config
    L20_2 = L20_2.DeletePlayerOwnedVehicle
    if L20_2 then
      L20_2 = exports
      L20_2 = L20_2.oxmysql
      L21_2 = L20_2
      L20_2 = L20_2.fetch
      L22_2 = "SELECT plate, vehicle FROM %s WHERE owner = ?"
      L23_2 = L22_2
      L22_2 = L22_2.format
      L24_2 = Config
      L24_2 = L24_2.ESXVehiclesTable
      L22_2 = L22_2(L23_2, L24_2)
      L23_2 = {}
      L24_2 = L18_2
      L23_2[1] = L24_2
      function L24_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
        if A0_3 then
          L1_3 = #A0_3
          if L1_3 then
            goto lbl_7
          end
        end
        L1_3 = 0
        ::lbl_7::
        if A0_3 then
          L2_3 = #A0_3
          if L2_3 > 0 then
            L2_3 = ipairs
            L3_3 = A0_3
            L2_3, L3_3, L4_3, L5_3 = L2_3(L3_3)
            for L6_3, L7_3 in L2_3, L3_3, L4_3, L5_3 do
              L8_3 = L7_3.plate
              if not L8_3 then
                L8_3 = "Unknown"
              end
              L9_3 = json
              L9_3 = L9_3.decode
              L10_3 = L7_3.vehicle
              if not L10_3 then
                L10_3 = "{}"
              end
              L9_3 = L9_3(L10_3)
              if L9_3 then
                L10_3 = L9_3.model
                if L10_3 then
                  L10_3 = tostring
                  L11_3 = L9_3.model
                  L10_3 = L10_3(L11_3)
                  if L10_3 then
                    goto lbl_38
                  end
                end
              end
              L10_3 = "UnknownModel"
              ::lbl_38::
              L11_3 = Config
              L11_3 = L11_3.Debug
              if L11_3 then
                L11_3 = print
                L12_3 = string
                L12_3 = L12_3.format
                L13_3 = "[devkit_bodybag] (ESX) Deleting veh plate=%s, model=%s"
                L14_3 = L8_3
                L15_3 = L10_3
                L12_3, L13_3, L14_3, L15_3 = L12_3(L13_3, L14_3, L15_3)
                L11_3(L12_3, L13_3, L14_3, L15_3)
              end
            end
          end
        end
        L2_3 = exports
        L2_3 = L2_3.oxmysql
        L3_3 = L2_3
        L2_3 = L2_3.execute
        L4_3 = "DELETE FROM %s WHERE owner = ?"
        L5_3 = L4_3
        L4_3 = L4_3.format
        L6_3 = Config
        L6_3 = L6_3.ESXVehiclesTable
        L4_3 = L4_3(L5_3, L6_3)
        L5_3 = {}
        L6_3 = L18_2
        L5_3[1] = L6_3
        L2_3(L3_3, L4_3, L5_3)
        L2_3 = Config
        L2_3 = L2_3.DeleteCharacter
        if L2_3 then
          L2_3 = exports
          L2_3 = L2_3.oxmysql
          L3_3 = L2_3
          L2_3 = L2_3.execute
          L4_3 = "DELETE FROM %s WHERE identifier = ?"
          L5_3 = L4_3
          L4_3 = L4_3.format
          L6_3 = Config
          L6_3 = L6_3.ESXUsersTable
          L4_3 = L4_3(L5_3, L6_3)
          L5_3 = {}
          L6_3 = L18_2
          L5_3[1] = L6_3
          L2_3(L3_3, L4_3, L5_3)
        end
        L2_3 = Config
        L2_3 = L2_3.Debug
        if L2_3 then
          L2_3 = print
          L3_3 = "[devkit_bodybag] (ESX) Deleted %d vehicles + user row for %s."
          L4_3 = L3_3
          L3_3 = L3_3.format
          L5_3 = L1_3
          L6_3 = L18_2
          L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3 = L3_3(L4_3, L5_3, L6_3)
          L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3)
        end
      end
      L20_2(L21_2, L22_2, L23_2, L24_2)
    else
      L20_2 = Config
      L20_2 = L20_2.DeleteCharacter
      if L20_2 then
        L20_2 = exports
        L20_2 = L20_2.oxmysql
        L21_2 = L20_2
        L20_2 = L20_2.execute
        L22_2 = "DELETE FROM %s WHERE identifier = ?"
        L23_2 = L22_2
        L22_2 = L22_2.format
        L24_2 = Config
        L24_2 = L24_2.ESXUsersTable
        L22_2 = L22_2(L23_2, L24_2)
        L23_2 = {}
        L24_2 = L18_2
        L23_2[1] = L24_2
        L20_2(L21_2, L22_2, L23_2)
      end
    end
  else
    L20_2 = L1_1
    if "qbx" ~= L20_2 then
      L20_2 = L1_1
    end
    if "qb" == L20_2 and L19_2 then
      function L20_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = Config
        L0_3 = L0_3.DeleteCharacter
        if L0_3 then
          L0_3 = exports
          L0_3 = L0_3.oxmysql
          L1_3 = L0_3
          L0_3 = L0_3.execute
          L2_3 = "DELETE FROM %s WHERE citizenid = ?"
          L3_3 = L2_3
          L2_3 = L2_3.format
          L4_3 = Config
          L4_3 = L4_3.QBCorePlayersTable
          L2_3 = L2_3(L3_3, L4_3)
          L3_3 = {}
          L4_3 = L19_2
          L3_3[1] = L4_3
          function L4_3(A0_4)
            local L1_4, L2_4, L3_4, L4_4
            L1_4 = Config
            L1_4 = L1_4.Debug
            if L1_4 then
              L1_4 = print
              L2_4 = "[devkit_bodybag] (QBCore) Deleted player record for %s."
              L3_4 = L2_4
              L2_4 = L2_4.format
              L4_4 = L19_2
              L2_4, L3_4, L4_4 = L2_4(L3_4, L4_4)
              L1_4(L2_4, L3_4, L4_4)
            end
          end
          L0_3(L1_3, L2_3, L3_3, L4_3)
        end
      end
      L21_2 = Config
      L21_2 = L21_2.DeletePlayerOwnedVehicle
      if L21_2 then
        L21_2 = exports
        L21_2 = L21_2.oxmysql
        L22_2 = L21_2
        L21_2 = L21_2.fetch
        L23_2 = "SELECT plate, mods FROM %s WHERE citizenid = ?"
        L24_2 = L23_2
        L23_2 = L23_2.format
        L25_2 = Config
        L25_2 = L25_2.QBCoreVehiclesTable
        L23_2 = L23_2(L24_2, L25_2)
        L24_2 = {}
        L25_2 = L19_2
        L24_2[1] = L25_2
        function L25_2(A0_3)
          local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3
          if A0_3 then
            L1_3 = #A0_3
            if L1_3 then
              goto lbl_7
            end
          end
          L1_3 = 0
          ::lbl_7::
          if A0_3 then
            L2_3 = #A0_3
            if L2_3 > 0 then
              L2_3 = ipairs
              L3_3 = A0_3
              L2_3, L3_3, L4_3, L5_3 = L2_3(L3_3)
              for L6_3, L7_3 in L2_3, L3_3, L4_3, L5_3 do
                L8_3 = L7_3.plate
                if not L8_3 then
                  L8_3 = "Unknown"
                end
                L9_3 = json
                L9_3 = L9_3.decode
                L10_3 = L7_3.mods
                if not L10_3 then
                  L10_3 = "{}"
                end
                L9_3 = L9_3(L10_3)
                if L9_3 then
                  L10_3 = L9_3.model
                  if L10_3 then
                    L10_3 = tostring
                    L11_3 = L9_3.model
                    L10_3 = L10_3(L11_3)
                    if L10_3 then
                      goto lbl_38
                    end
                  end
                end
                L10_3 = "UnknownModel"
                ::lbl_38::
                L11_3 = Config
                L11_3 = L11_3.Debug
                if L11_3 then
                  L11_3 = print
                  L12_3 = string
                  L12_3 = L12_3.format
                  L13_3 = "[devkit_bodybag] (QBCore) Deleting veh plate=%s, model=%s"
                  L14_3 = L8_3
                  L15_3 = L10_3
                  L12_3, L13_3, L14_3, L15_3 = L12_3(L13_3, L14_3, L15_3)
                  L11_3(L12_3, L13_3, L14_3, L15_3)
                end
              end
            end
          end
          L2_3 = exports
          L2_3 = L2_3.oxmysql
          L3_3 = L2_3
          L2_3 = L2_3.execute
          L4_3 = "DELETE FROM %s WHERE citizenid = ?"
          L5_3 = L4_3
          L4_3 = L4_3.format
          L6_3 = Config
          L6_3 = L6_3.QBCoreVehiclesTable
          L4_3 = L4_3(L5_3, L6_3)
          L5_3 = {}
          L6_3 = L19_2
          L5_3[1] = L6_3
          function L6_3(A0_4)
            local L1_4, L2_4, L3_4, L4_4, L5_4
            L1_4 = L20_2
            L1_4()
            L1_4 = Config
            L1_4 = L1_4.Debug
            if L1_4 then
              L1_4 = print
              L2_4 = "[devkit_bodybag] (QBCore) Deleted %d vehicles for %s."
              L3_4 = L2_4
              L2_4 = L2_4.format
              L4_4 = L1_3
              L5_4 = L19_2
              L2_4, L3_4, L4_4, L5_4 = L2_4(L3_4, L4_4, L5_4)
              L1_4(L2_4, L3_4, L4_4, L5_4)
            end
          end
          L2_3(L3_3, L4_3, L5_3, L6_3)
        end
        L21_2(L22_2, L23_2, L24_2, L25_2)
      else
        L21_2 = L20_2
        L21_2()
      end
    end
  end
end
L7_1 = CreateThread
function L8_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = Wait
  L1_2 = 1000
  L0_2(L1_2)
  L0_2 = L1_1
  if "esx" == L0_2 then
    L0_2 = Config
    L0_2 = L0_2.GulagScript
    if L0_2 then
      L0_2 = L0_1.RegisterUsableItem
      L1_2 = Config
      L1_2 = L1_2.BodyBagItem
      L1_2 = L1_2.item
      function L2_2(A0_3)
        local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
        L1_3 = L0_1.GetPlayerFromId
        L2_3 = A0_3
        L1_3 = L1_3(L2_3)
        if not L1_3 then
          return
        end
        L2_3 = Config
        L2_3 = L2_3.BodyBagItem
        L2_3 = L2_3.remove
        if L2_3 then
          L2_3 = L1_3.getInventoryItem
          L3_3 = Config
          L3_3 = L3_3.BodyBagItem
          L3_3 = L3_3.item
          L2_3 = L2_3(L3_3)
          L2_3 = L2_3.count
          if not L2_3 then
            L2_3 = 0
          end
          L3_3 = Config
          L3_3 = L3_3.BodyBagItem
          L3_3 = L3_3.ItemAmount
          if L2_3 < L3_3 then
            L3_3 = TriggerClientEvent
            L4_3 = "devkit_bodybag:notify"
            L5_3 = A0_3
            L6_3 = Config
            L6_3 = L6_3.NotificationMessages
            L6_3 = L6_3.MissingItem
            L3_3(L4_3, L5_3, L6_3)
            return
          end
          L3_3 = L1_3.removeInventoryItem
          L4_3 = Config
          L4_3 = L4_3.BodyBagItem
          L4_3 = L4_3.item
          L5_3 = Config
          L5_3 = L5_3.BodyBagItem
          L5_3 = L5_3.ItemAmount
          L3_3(L4_3, L5_3)
        end
        L2_3 = TriggerClientEvent
        L3_3 = "devkit_bodybag:useBodyBagGulag"
        L4_3 = A0_3
        L2_3(L3_3, L4_3)
      end
      L0_2(L1_2, L2_2)
    else
      L0_2 = L0_1.RegisterUsableItem
      L1_2 = Config
      L1_2 = L1_2.BodyBagItem
      L1_2 = L1_2.item
      function L2_2(A0_3)
        local L1_3, L2_3, L3_3
        L1_3 = TriggerClientEvent
        L2_3 = "devkit_bodybag:UseBodybagItem"
        L3_3 = A0_3
        L1_3(L2_3, L3_3)
      end
      L0_2(L1_2, L2_2)
    end
  else
    L0_2 = L1_1
    if "qbx" == L0_2 then
      L0_2 = exports
      L0_2 = L0_2.qbx_core
      L1_2 = L0_2
      L0_2 = L0_2.CreateUseableItem
      L2_2 = Config
      L2_2 = L2_2.BodyBagItem
      L2_2 = L2_2.item
      function L3_2(A0_3, A1_3)
        local L2_3, L3_3, L4_3
        L2_3 = TriggerClientEvent
        L3_3 = Config
        L3_3 = L3_3.GulagScript
        if L3_3 then
          L3_3 = "devkit_bodybag:useBodyBagGulag"
          if L3_3 then
            goto lbl_10
          end
        end
        L3_3 = "devkit_bodybag:UseBodybagItem"
        ::lbl_10::
        L4_3 = A0_3
        L2_3(L3_3, L4_3)
      end
      L0_2(L1_2, L2_2, L3_2)
    else
      L0_2 = L1_1
      if "qb" == L0_2 then
        L0_2 = Config
        L0_2 = L0_2.GulagScript
        if L0_2 then
          L0_2 = L0_1.Functions
          L0_2 = L0_2.CreateUseableItem
          L1_2 = Config
          L1_2 = L1_2.BodyBagItem
          L1_2 = L1_2.item
          function L2_2(A0_3, A1_3)
            local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
            L2_3 = L0_1.Functions
            L2_3 = L2_3.GetPlayer
            L3_3 = A0_3
            L2_3 = L2_3(L3_3)
            if not L2_3 then
              return
            end
            L3_3 = Config
            L3_3 = L3_3.BodyBagItem
            L3_3 = L3_3.remove
            if L3_3 then
              L3_3 = L2_3.Functions
              L3_3 = L3_3.GetItemByName
              L4_3 = Config
              L4_3 = L4_3.BodyBagItem
              L4_3 = L4_3.item
              L3_3 = L3_3(L4_3)
              if L3_3 then
                L4_3 = L3_3.amount
                L5_3 = Config
                L5_3 = L5_3.BodyBagItem
                L5_3 = L5_3.ItemAmount
                if not (L4_3 < L5_3) then
                  goto lbl_35
                end
              end
              L4_3 = TriggerClientEvent
              L5_3 = "devkit_bodybag:notify"
              L6_3 = A0_3
              L7_3 = Config
              L7_3 = L7_3.NotificationMessages
              L7_3 = L7_3.MissingItem
              L4_3(L5_3, L6_3, L7_3)
              do return end
              ::lbl_35::
              L4_3 = L2_3.Functions
              L4_3 = L4_3.RemoveItem
              L5_3 = Config
              L5_3 = L5_3.BodyBagItem
              L5_3 = L5_3.item
              L6_3 = Config
              L6_3 = L6_3.BodyBagItem
              L6_3 = L6_3.ItemAmount
              L4_3(L5_3, L6_3)
            end
            L3_3 = TriggerClientEvent
            L4_3 = "devkit_bodybag:useBodyBagGulag"
            L5_3 = A0_3
            L3_3(L4_3, L5_3)
          end
          L0_2(L1_2, L2_2)
        else
          L0_2 = L0_1.Functions
          L0_2 = L0_2.CreateUseableItem
          L1_2 = Config
          L1_2 = L1_2.BodyBagItem
          L1_2 = L1_2.item
          function L2_2(A0_3, A1_3)
            local L2_3, L3_3, L4_3
            L2_3 = TriggerClientEvent
            L3_3 = "devkit_bodybag:UseBodybagItem"
            L4_3 = A0_3
            L2_3(L3_3, L4_3)
          end
          L0_2(L1_2, L2_2)
        end
      end
    end
  end
end
L7_1(L8_1)
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = GetHashKey
  L2_2 = Config
  L2_2 = L2_2.BodyBagProp
  L1_2 = L1_2(L2_2)
  L2_2 = CreateObject
  L3_2 = L1_2
  L4_2 = A0_2.x
  L5_2 = A0_2.y
  L6_2 = A0_2.z
  L7_2 = true
  L8_2 = true
  L9_2 = false
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  while true do
    L3_2 = DoesEntityExist
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      break
    end
    L3_2 = Wait
    L4_2 = 10
    L3_2(L4_2)
  end
  return L2_2
end
CreateBodybagEntity = L7_1
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = GetEntityCoords
  L2_2 = GetPlayerPed
  L3_2 = A0_2
  L2_2, L3_2, L4_2, L5_2, L6_2, L7_2 = L2_2(L3_2)
  L1_2 = L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2)
  L2_2 = CreateBodybagEntity
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = DoesEntityExist
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L3_2 = NetworkGetNetworkIdFromEntity
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = Player
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.state
  L4_2.bodybagNetId = L3_2
  L4_2 = TriggerClientEvent
  L5_2 = "devkit_bodybag:AddBodybag"
  L6_2 = A0_2
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = TriggerClientEvent
  L5_2 = "devkit_bodybag:AddBodybagTargetOptions"
  L6_2 = -1
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end
CreateBodybag = L7_1
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Player
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.state
  L1_2 = L1_2.bodybagNetId
  if not L1_2 then
    return
  end
  L2_2 = TriggerClientEvent
  L3_2 = "devkit_bodybag:RemoveBodybag"
  L4_2 = A0_2
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = NetworkGetEntityFromNetworkId
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = DoesEntityExist
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L3_2 = DeleteEntity
    L4_2 = L2_2
    L3_2(L4_2)
  end
  L3_2 = Player
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.state
  L3_2.bodybagNetId = nil
end
DeleteBodybag = L7_1
L7_1 = RegisterNetEvent
L8_1 = "devkit_bodybag:AttemptUseBodybag"
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = source
  L2_2 = GetEntityCoords
  L3_2 = GetPlayerPed
  L4_2 = L1_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2 = GetEntityCoords
  L4_2 = GetPlayerPed
  L5_2 = A0_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = L2_2 - L3_2
  L4_2 = #L4_2
  L5_2 = Config
  L5_2 = L5_2.CheckDistance
  if L4_2 > L5_2 then
    L4_2 = TriggerEvent
    L5_2 = "devkit_bodybagSV:notify"
    L6_2 = L1_2
    L7_2 = "They are too far away!"
    L8_2 = "error"
    L4_2(L5_2, L6_2, L7_2, L8_2)
    return
  end
  L4_2 = UseBodybagItem
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  L4_2 = Player
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.state
  L4_2 = L4_2.bodybagNetId
  L4_2 = nil ~= L4_2
  if L4_2 then
    L5_2 = TriggerEvent
    L6_2 = "devkit_bodybagSV:notify"
    L7_2 = L1_2
    L8_2 = "That player is already in a bodybag!"
    L9_2 = "error"
    L5_2(L6_2, L7_2, L8_2, L9_2)
    return
  end
  L5_2 = CreateBodybag
  L6_2 = A0_2
  L5_2(L6_2)
end
L7_1(L8_1, L9_1)
L7_1 = RegisterNetEvent
L8_1 = "devkit_bodybag:AttemptRemoveBodybag"
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = source
  L2_2 = false
  L3_2 = pairs
  L4_2 = GetPlayers
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2 = L4_2()
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = tonumber
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    L8_2 = L9_2
    L9_2 = Player
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    L9_2 = L9_2.state
    L9_2 = L9_2.bodybagNetId
    if L9_2 == A0_2 then
      if L8_2 == L1_2 then
        L10_2 = TriggerEvent
        L11_2 = "devkit_bodybagSV:notify"
        L12_2 = L1_2
        L13_2 = "You cannot remove your own bodybag!"
        L14_2 = "error"
        L10_2(L11_2, L12_2, L13_2, L14_2)
        return
      end
      L10_2 = DeleteBodybag
      L11_2 = L8_2
      L10_2(L11_2)
      L2_2 = true
      break
    end
  end
  if L2_2 then
    L3_2 = ReturnBodybagItem
    L4_2 = L1_2
    L3_2(L4_2)
    L3_2 = TriggerEvent
    L4_2 = "devkit_bodybagSV:notify"
    L5_2 = L1_2
    L6_2 = "Bodybag removed!"
    L7_2 = "success"
    L3_2(L4_2, L5_2, L6_2, L7_2)
  else
    L3_2 = TriggerEvent
    L4_2 = "devkit_bodybagSV:notify"
    L5_2 = L1_2
    L6_2 = "No valid bodybag found!"
    L7_2 = "error"
    L3_2(L4_2, L5_2, L6_2, L7_2)
  end
end
L7_1(L8_1, L9_1)
L7_1 = RegisterNetEvent
L8_1 = "devkit_bodybag:bagAndGulag"
function L9_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = A0_2 or nil
  if not A0_2 then
    L4_2 = source
  end
  L5_2 = GetPlayerName
  L6_2 = A1_2
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = "Unknown"
  end
  L6_2 = L1_1
  if "esx" == L6_2 then
    L6_2 = L0_1.GetPlayerFromId
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L7_2 = L6_2.get
      L8_2 = "firstName"
      L7_2 = L7_2(L8_2)
      if not L7_2 then
        L7_2 = L6_2.get
        L8_2 = "firstname"
        L7_2 = L7_2(L8_2)
      end
      L8_2 = L6_2.get
      L9_2 = "lastName"
      L8_2 = L8_2(L9_2)
      if not L8_2 then
        L8_2 = L6_2.get
        L9_2 = "lastname"
        L8_2 = L8_2(L9_2)
      end
      if L7_2 and L8_2 then
        L9_2 = L7_2
        L10_2 = " "
        L11_2 = L8_2
        L9_2 = L9_2 .. L10_2 .. L11_2
        L5_2 = L9_2
      else
        L9_2 = L6_2.getName
        L9_2 = L9_2()
        L5_2 = L9_2
      end
    end
  else
    L6_2 = L1_1
    if "qbx" ~= L6_2 then
      L6_2 = L1_1
      if "qb" ~= L6_2 then
        goto lbl_80
      end
    end
    L6_2 = L0_1.Functions
    L6_2 = L6_2.GetPlayer
    L7_2 = A1_2
    L6_2 = L6_2(L7_2)
    if L6_2 then
      L7_2 = L6_2.PlayerData
      if L7_2 then
        L7_2 = L6_2.PlayerData
        L7_2 = L7_2.charinfo
        if L7_2 then
          L7_2 = L6_2.PlayerData
          L7_2 = L7_2.charinfo
          L8_2 = L7_2.firstname
          if not L8_2 then
            L8_2 = "Unknown"
          end
          L9_2 = " "
          L10_2 = L7_2.lastname
          if not L10_2 then
            L10_2 = "Unknown"
          end
          L8_2 = L8_2 .. L9_2 .. L10_2
          L5_2 = L8_2
        end
      end
    end
  end
  ::lbl_80::
  L6_2 = nil
  L7_2 = nil
  L8_2 = L1_1
  if "esx" == L8_2 then
    L8_2 = L0_1.GetPlayerFromId
    L9_2 = L4_2
    L8_2 = L8_2(L9_2)
    L6_2 = L8_2
    L8_2 = L0_1.GetPlayerFromId
    L9_2 = A1_2
    L8_2 = L8_2(L9_2)
    L7_2 = L8_2
  else
    L8_2 = L1_1
    if "qbx" ~= L8_2 then
      L8_2 = L1_1
      if "qb" ~= L8_2 then
        goto lbl_109
      end
    end
    L8_2 = L0_1.Functions
    L8_2 = L8_2.GetPlayer
    L9_2 = L4_2
    L8_2 = L8_2(L9_2)
    L6_2 = L8_2
    L8_2 = L0_1.Functions
    L8_2 = L8_2.GetPlayer
    L9_2 = A1_2
    L8_2 = L8_2(L9_2)
    L7_2 = L8_2
  end
  ::lbl_109::
  if not L6_2 or not L7_2 then
    return
  end
  L8_2 = GetResourceState
  L9_2 = "wasabi_ambulance"
  L8_2 = L8_2(L9_2)
  if "started" == L8_2 then
    L8_2 = exports
    L8_2 = L8_2.wasabi_ambulance
    L9_2 = L8_2
    L8_2 = L8_2.RevivePlayer
    L10_2 = A1_2
    L8_2(L9_2, L10_2)
  else
    L8_2 = GetResourceState
    L9_2 = "ak47_ambulancejob"
    L8_2 = L8_2(L9_2)
    if "started" == L8_2 then
      L8_2 = TriggerEvent
      L9_2 = "ak47_ambulancejob:revive"
      L10_2 = A1_2
      L8_2(L9_2, L10_2)
    else
      L8_2 = GetResourceState
      L9_2 = "ak47_qb_ambulancejob"
      L8_2 = L8_2(L9_2)
      if "started" == L8_2 then
        L8_2 = TriggerEvent
        L9_2 = "ak47_qb_ambulancejob:revive"
        L10_2 = A1_2
        L8_2(L9_2, L10_2)
      else
        L8_2 = GetResourceState
        L9_2 = "esx_ambulancejob"
        L8_2 = L8_2(L9_2)
        if "started" == L8_2 then
          L8_2 = TriggerClientEvent
          L9_2 = "esx_ambulancejob:revive"
          L10_2 = A1_2
          L8_2(L9_2, L10_2)
        end
      end
    end
  end
  L8_2 = TriggerClientEvent
  L9_2 = "devkit_bodybag:RemoveBodybag"
  L10_2 = A1_2
  L8_2(L9_2, L10_2)
  L8_2 = exports
  L8_2 = L8_2.devkit_gulag
  if L8_2 then
    L8_2 = exports
    L8_2 = L8_2.devkit_gulag
    L9_2 = L8_2
    L8_2 = L8_2.SendToGulag
    L10_2 = A1_2
    L11_2 = A2_2
    L12_2 = A3_2
    L8_2(L9_2, L10_2, L11_2, L12_2)
    L8_2 = TriggerEvent
    L9_2 = "devkit_bodybagSV:notify"
    L10_2 = L4_2
    L11_2 = "Sent to gulag for "
    L12_2 = A2_2
    L13_2 = " minute(s)."
    L11_2 = L11_2 .. L12_2 .. L13_2
    L12_2 = "success"
    L8_2(L9_2, L10_2, L11_2, L12_2)
    L8_2 = TriggerEvent
    L9_2 = "devkit_bodybag:Server:Broadcast"
    L10_2 = Config
    L10_2 = L10_2.FuneralAnnouncementTitle
    L11_2 = Config
    L11_2 = L11_2.FuneralAnnouncementMessage
    L12_2 = Config
    L12_2 = L12_2.FuneralAnnouncementBottomMessage
    L13_2 = Config
    L13_2 = L13_2.FuneralAnnouncementTime
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  else
    L8_2 = print
    L9_2 = "[devkit_bodybag] devkit_gulag resource not found; cannot send to gulag."
    L8_2(L9_2)
  end
end
L7_1(L8_1, L9_1)
L7_1 = RegisterNetEvent
L8_1 = "devkit_bodybag:serverBuryPlayer"
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = source
  if not L1_2 or not A0_2 then
    L2_2 = Config
    L2_2 = L2_2.Debug
    if L2_2 then
      L2_2 = print
      L3_2 = "[devkit_bodybag] Invalid parameters in serverBuryPlayer"
      L2_2(L3_2)
    end
    return
  end
  L2_2 = GetPlayerName
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = GetPlayerEndpoint
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if nil ~= L2_2 then
      goto lbl_32
    end
  end
  L2_2 = Config
  L2_2 = L2_2.Debug
  if L2_2 then
    L2_2 = print
    L3_2 = "[devkit_bodybag] Invalid source player in serverBuryPlayer"
    L2_2(L3_2)
  end
  do return end
  ::lbl_32::
  L2_2 = GetPlayerName
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = Config
    L2_2 = L2_2.Debug
    if L2_2 then
      L2_2 = print
      L3_2 = "[devkit_bodybag] Invalid target player in serverBuryPlayer"
      L2_2(L3_2)
    end
    return
  end
  if L1_2 == A0_2 then
    L2_2 = TriggerEvent
    L3_2 = "devkit_bodybagSV:notify"
    L4_2 = L1_2
    L5_2 = "You cannot bury yourself!"
    L6_2 = "error"
    L2_2(L3_2, L4_2, L5_2, L6_2)
    return
  end
  L2_2 = GetEntityCoords
  L3_2 = GetPlayerPed
  L4_2 = L1_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L3_2 = GetEntityCoords
  L4_2 = GetPlayerPed
  L5_2 = A0_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = Config
  L4_2 = L4_2.Shovel
  L4_2 = L4_2.required
  if L4_2 then
    L4_2 = false
    L5_2 = L1_1
    if "esx" == L5_2 then
      L5_2 = L0_1.GetPlayerFromId
      L6_2 = L1_2
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L6_2 = L5_2.getInventoryItem
        L7_2 = Config
        L7_2 = L7_2.Shovel
        L7_2 = L7_2.item
        L6_2 = L6_2(L7_2)
        L4_2 = L6_2 or L4_2
        if L6_2 then
          L7_2 = L6_2.count
          L4_2 = L7_2 > 0
        end
      end
    else
      L5_2 = L1_1
      if "qbx" == L5_2 then
        L5_2 = exports
        L5_2 = L5_2.ox_inventory
        L6_2 = L5_2
        L5_2 = L5_2.GetItemCount
        L7_2 = L1_2
        L8_2 = Config
        L8_2 = L8_2.Shovel
        L8_2 = L8_2.item
        L5_2 = L5_2(L6_2, L7_2, L8_2)
        L4_2 = L5_2 > 0
      else
        L5_2 = L1_1
        if "qb" == L5_2 then
          L5_2 = L0_1.Functions
          L5_2 = L5_2.GetPlayer
          L6_2 = L1_2
          L5_2 = L5_2(L6_2)
          if L5_2 then
            L6_2 = Config
            L6_2 = L6_2.QboxHasItemFix
            if L6_2 then
              L6_2 = exports
              L6_2 = L6_2.ox_inventory
              L7_2 = L6_2
              L6_2 = L6_2.GetItemCount
              L8_2 = L1_2
              L9_2 = Config
              L9_2 = L9_2.Shovel
              L9_2 = L9_2.item
              L6_2 = L6_2(L7_2, L8_2, L9_2)
              L4_2 = L6_2 > 0
            else
              L6_2 = L5_2.Functions
              L6_2 = L6_2.GetItemByName
              L7_2 = Config
              L7_2 = L7_2.Shovel
              L7_2 = L7_2.item
              L6_2 = L6_2(L7_2)
              L4_2 = L6_2 or L4_2
              if L6_2 then
                L7_2 = L6_2.amount
                L4_2 = L7_2 > 0
              end
            end
          end
        end
      end
    end
    if not L4_2 then
      L5_2 = TriggerEvent
      L6_2 = "devkit_bodybagSV:notify"
      L7_2 = L1_2
      L8_2 = "You need a shovel!"
      L9_2 = "error"
      L5_2(L6_2, L7_2, L8_2, L9_2)
      return
    end
  end
  L4_2 = GetPlayerName
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = "Unknown"
  end
  L5_2 = L2_2 - L3_2
  L5_2 = #L5_2
  L6_2 = Config
  L6_2 = L6_2.CheckDistance
  if L5_2 > L6_2 then
    L5_2 = TriggerEvent
    L6_2 = "devkit_bodybagSV:notify"
    L7_2 = L1_2
    L8_2 = "They are too far away!"
    L9_2 = "error"
    L5_2(L6_2, L7_2, L8_2, L9_2)
    return
  end
  L5_2 = Player
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.state
  L5_2 = L5_2.bodybagNetId
  if not L5_2 then
    L6_2 = TriggerEvent
    L7_2 = "devkit_bodybagSV:notify"
    L8_2 = L1_2
    L9_2 = "That player is not in a bodybag!"
    L10_2 = "error"
    L6_2(L7_2, L8_2, L9_2, L10_2)
    return
  end
  L6_2 = Config
  L6_2 = L6_2.Shovel
  L6_2 = L6_2.required
  if L6_2 then
    L6_2 = Config
    L6_2 = L6_2.Shovel
    L6_2 = L6_2.remove
    if L6_2 then
      L6_2 = L1_1
      if "esx" == L6_2 then
        L6_2 = L0_1.GetPlayerFromId
        L7_2 = L1_2
        L6_2 = L6_2(L7_2)
        if L6_2 then
          L7_2 = L6_2.removeInventoryItem
          L8_2 = Config
          L8_2 = L8_2.Shovel
          L8_2 = L8_2.item
          L9_2 = 1
          L7_2(L8_2, L9_2)
        end
      else
        L6_2 = L1_1
        if "qbx" ~= L6_2 then
          L6_2 = L1_1
          if "qb" ~= L6_2 then
            goto lbl_233
          end
        end
        L6_2 = L0_1.Functions
        L6_2 = L6_2.GetPlayer
        L7_2 = L1_2
        L6_2 = L6_2(L7_2)
        if L6_2 then
          L7_2 = L6_2.Functions
          L7_2 = L7_2.RemoveItem
          L8_2 = Config
          L8_2 = L8_2.Shovel
          L8_2 = L8_2.item
          L9_2 = 1
          L7_2(L8_2, L9_2)
        end
      end
    end
  end
  ::lbl_233::
  L6_2 = DeleteBodybag
  L7_2 = A0_2
  L6_2(L7_2)
  L6_2 = Config
  L6_2 = L6_2.GulagScript
  if L6_2 then
    L6_2 = TriggerEvent
    L7_2 = "devkit_bodybag:bagAndGulag"
    L8_2 = L1_2
    L9_2 = A0_2
    L10_2 = Config
    L10_2 = L10_2.GulagTime
    L11_2 = "Body Baggedd"
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
  else
    L6_2 = L6_1
    L7_2 = L1_2
    L8_2 = A0_2
    L9_2 = "bury"
    L6_2(L7_2, L8_2, L9_2)
  end
end
L7_1(L8_1, L9_1)
L7_1 = RegisterNetEvent
L8_1 = "devkit_bodybag:serverReplaceWithCoffin"
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = source
  if not L1_2 or not A0_2 then
    L2_2 = Config
    L2_2 = L2_2.Debug
    if L2_2 then
      L2_2 = print
      L3_2 = "[devkit_bodybag] Invalid parameters in serverReplaceWithCoffin"
      L2_2(L3_2)
    end
    return
  end
  L2_2 = GetPlayerName
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = GetPlayerEndpoint
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if nil ~= L2_2 then
      goto lbl_32
    end
  end
  L2_2 = Config
  L2_2 = L2_2.Debug
  if L2_2 then
    L2_2 = print
    L3_2 = "[devkit_bodybag] Invalid source player in serverReplaceWithCoffin"
    L2_2(L3_2)
  end
  do return end
  ::lbl_32::
  L2_2 = GetPlayerName
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = Config
    L2_2 = L2_2.Debug
    if L2_2 then
      L2_2 = print
      L3_2 = "[devkit_bodybag] Invalid target player in serverReplaceWithCoffin"
      L2_2(L3_2)
    end
    return
  end
  if L1_2 == A0_2 then
    L2_2 = TriggerEvent
    L3_2 = "devkit_bodybagSV:notify"
    L4_2 = L1_2
    L5_2 = "You cannot dump yourself!"
    L6_2 = "error"
    L2_2(L3_2, L4_2, L5_2, L6_2)
    return
  end
  L2_2 = GetEntityCoords
  L3_2 = GetPlayerPed
  L4_2 = L1_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L3_2 = GetEntityCoords
  L4_2 = GetPlayerPed
  L5_2 = A0_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  L4_2 = L2_2 - L3_2
  L4_2 = #L4_2
  L5_2 = Config
  L5_2 = L5_2.CheckDistance
  if L4_2 > L5_2 then
    L4_2 = TriggerEvent
    L5_2 = "devkit_bodybagSV:notify"
    L6_2 = L1_2
    L7_2 = "They are too far away!"
    L8_2 = "error"
    L4_2(L5_2, L6_2, L7_2, L8_2)
    return
  end
  L4_2 = Player
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.state
  L4_2 = L4_2.bodybagNetId
  if not L4_2 then
    L5_2 = TriggerEvent
    L6_2 = "devkit_bodybagSV:notify"
    L7_2 = L1_2
    L8_2 = "That player is not in a bodybag!"
    L9_2 = "error"
    L5_2(L6_2, L7_2, L8_2, L9_2)
    return
  end
  L5_2 = Config
  L5_2 = L5_2.CoffinItem
  L5_2 = L5_2.required
  if L5_2 then
    L5_2 = false
    L6_2 = L1_1
    if "esx" == L6_2 then
      L6_2 = L0_1.GetPlayerFromId
      L7_2 = L1_2
      L6_2 = L6_2(L7_2)
      if L6_2 then
        L7_2 = L6_2.getInventoryItem
        L8_2 = Config
        L8_2 = L8_2.CoffinItem
        L8_2 = L8_2.item
        L7_2 = L7_2(L8_2)
        L5_2 = L7_2 or L5_2
        if L7_2 then
          L8_2 = L7_2.count
          L5_2 = L8_2 > 0
        end
      end
    else
      L6_2 = L1_1
      if "qbx" == L6_2 then
        L6_2 = exports
        L6_2 = L6_2.ox_inventory
        L7_2 = L6_2
        L6_2 = L6_2.GetItemCount
        L8_2 = L1_2
        L9_2 = Config
        L9_2 = L9_2.CoffinItem
        L9_2 = L9_2.item
        L6_2 = L6_2(L7_2, L8_2, L9_2)
        L5_2 = L6_2 > 0
      else
        L6_2 = L1_1
        if "qb" == L6_2 then
          L6_2 = L0_1.Functions
          L6_2 = L6_2.GetPlayer
          L7_2 = L1_2
          L6_2 = L6_2(L7_2)
          if L6_2 then
            L7_2 = Config
            L7_2 = L7_2.QboxHasItemFix
            if L7_2 then
              L7_2 = exports
              L7_2 = L7_2.ox_inventory
              L8_2 = L7_2
              L7_2 = L7_2.GetItemCount
              L9_2 = L1_2
              L10_2 = Config
              L10_2 = L10_2.CoffinItem
              L10_2 = L10_2.item
              L7_2 = L7_2(L8_2, L9_2, L10_2)
              L5_2 = L7_2 > 0
            else
              L7_2 = L6_2.Functions
              L7_2 = L7_2.GetItemByName
              L8_2 = Config
              L8_2 = L8_2.CoffinItem
              L8_2 = L8_2.item
              L7_2 = L7_2(L8_2)
              L5_2 = L7_2 or L5_2
              if L7_2 then
                L8_2 = L7_2.amount
                L5_2 = L8_2 > 0
              end
            end
          end
        end
      end
    end
    if not L5_2 then
      L6_2 = TriggerEvent
      L7_2 = "devkit_bodybagSV:notify"
      L8_2 = L1_2
      L9_2 = "You need a coffin!"
      L10_2 = "error"
      L6_2(L7_2, L8_2, L9_2, L10_2)
      return
    end
  end
  L5_2 = Config
  L5_2 = L5_2.CoffinItem
  L5_2 = L5_2.remove
  if L5_2 then
    L5_2 = L1_1
    if "esx" == L5_2 then
      L5_2 = L0_1.GetPlayerFromId
      L6_2 = L1_2
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L6_2 = L5_2.removeInventoryItem
        L7_2 = Config
        L7_2 = L7_2.CoffinItem
        L7_2 = L7_2.item
        L8_2 = 1
        L6_2(L7_2, L8_2)
      end
    else
      L5_2 = L1_1
      if "qbx" ~= L5_2 then
        L5_2 = L1_1
        if "qb" ~= L5_2 then
          goto lbl_222
        end
      end
      L5_2 = L0_1.Functions
      L5_2 = L5_2.GetPlayer
      L6_2 = L1_2
      L5_2 = L5_2(L6_2)
      if L5_2 then
        L6_2 = L5_2.Functions
        L6_2 = L6_2.RemoveItem
        L7_2 = Config
        L7_2 = L7_2.CoffinItem
        L7_2 = L7_2.item
        L8_2 = 1
        L6_2(L7_2, L8_2)
      end
    end
  end
  ::lbl_222::
  L5_2 = NetworkGetEntityFromNetworkId
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L6_2 = GetEntityCoords
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = DoesEntityExist
  L8_2 = L5_2
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = DeleteEntity
    L8_2 = L5_2
    L7_2(L8_2)
  end
  L7_2 = Player
  L8_2 = A0_2
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2.state
  L7_2.bodybagNetId = nil
  L7_2 = TriggerClientEvent
  L8_2 = "devkit_bodybag:RemoveBodybagCoffin"
  L9_2 = A0_2
  L10_2 = L4_2
  L7_2(L8_2, L9_2, L10_2)
  L7_2 = GetHashKey
  L8_2 = Config
  L8_2 = L8_2.WeightedCoffinProp
  L7_2 = L7_2(L8_2)
  L8_2 = CreateObject
  L9_2 = L7_2
  L10_2 = L6_2.x
  L11_2 = L6_2.y
  L12_2 = L6_2.z
  L13_2 = true
  L14_2 = true
  L15_2 = false
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
  while true do
    L9_2 = DoesEntityExist
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    if L9_2 then
      break
    end
    L9_2 = Wait
    L10_2 = 10
    L9_2(L10_2)
  end
  L9_2 = NetworkGetNetworkIdFromEntity
  L10_2 = L8_2
  L9_2 = L9_2(L10_2)
  L10_2 = Player
  L11_2 = A0_2
  L10_2 = L10_2(L11_2)
  L10_2 = L10_2.state
  L10_2.coffinNetId = L9_2
  L10_2 = FreezeEntityPosition
  L11_2 = L8_2
  L12_2 = true
  L10_2(L11_2, L12_2)
  L10_2 = TriggerClientEvent
  L11_2 = "devkit_bodybag:AddBodybagTargetOptions"
  L12_2 = -1
  L13_2 = L9_2
  L10_2(L11_2, L12_2, L13_2)
end
L7_1(L8_1, L9_1)
L7_1 = RegisterNetEvent
L8_1 = "devkit_bodybag:serverFinishDump"
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = source
  if not L1_2 or not A0_2 then
    L2_2 = Config
    L2_2 = L2_2.Debug
    if L2_2 then
      L2_2 = print
      L3_2 = "[devkit_bodybag] Invalid parameters in serverFinishDump"
      L2_2(L3_2)
    end
    return
  end
  L2_2 = GetPlayerName
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L2_2 = GetPlayerEndpoint
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if nil ~= L2_2 then
      goto lbl_32
    end
  end
  L2_2 = Config
  L2_2 = L2_2.Debug
  if L2_2 then
    L2_2 = print
    L3_2 = "[devkit_bodybag] Invalid source player in serverFinishDump"
    L2_2(L3_2)
  end
  do return end
  ::lbl_32::
  L2_2 = GetPlayerName
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = Config
    L2_2 = L2_2.Debug
    if L2_2 then
      L2_2 = print
      L3_2 = "[devkit_bodybag] Invalid target player in serverFinishDump"
      L2_2(L3_2)
    end
    return
  end
  if L1_2 == A0_2 then
    L2_2 = TriggerEvent
    L3_2 = "devkit_bodybagSV:notify"
    L4_2 = L1_2
    L5_2 = "You cannot dump yourself!"
    L6_2 = "error"
    L2_2(L3_2, L4_2, L5_2, L6_2)
    return
  end
  L2_2 = GetEntityCoords
  L3_2 = GetPlayerPed
  L4_2 = L1_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L3_2(L4_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L3_2 = GetEntityCoords
  L4_2 = GetPlayerPed
  L5_2 = A0_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L4_2(L5_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L4_2 = GetPlayerName
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = "Unknown"
  end
  L5_2 = L2_2 - L3_2
  L5_2 = #L5_2
  L6_2 = Config
  L6_2 = L6_2.CheckDistance
  if L5_2 > L6_2 then
    L5_2 = TriggerEvent
    L6_2 = "devkit_bodybagSV:notify"
    L7_2 = L1_2
    L8_2 = "They are too far away!"
    L9_2 = "error"
    L5_2(L6_2, L7_2, L8_2, L9_2)
    return
  end
  L5_2 = Player
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.state
  L5_2 = L5_2.coffinNetId
  if not L5_2 then
    L6_2 = TriggerEvent
    L7_2 = "devkit_bodybagSV:notify"
    L8_2 = L1_2
    L9_2 = "No coffin found for that player!"
    L10_2 = "error"
    L6_2(L7_2, L8_2, L9_2, L10_2)
    return
  end
  L6_2 = NetworkGetEntityFromNetworkId
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = DoesEntityExist
  L8_2 = L6_2
  L7_2 = L7_2(L8_2)
  if L7_2 then
    L7_2 = DeleteEntity
    L8_2 = L6_2
    L7_2(L8_2)
  end
  L7_2 = Player
  L8_2 = A0_2
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2.state
  L7_2.coffinNetId = nil
  L7_2 = Config
  L7_2 = L7_2.GulagScript
  if L7_2 then
    L7_2 = TriggerEvent
    L8_2 = "devkit_bodybag:bagAndGulag"
    L9_2 = L1_2
    L10_2 = A0_2
    L11_2 = Config
    L11_2 = L11_2.GulagTime
    L12_2 = "Body Dumped"
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
    L7_2 = TriggerEvent
    L8_2 = "devkit_bodybag:Server:Broadcast"
    L9_2 = Config
    L9_2 = L9_2.FuneralAnnouncementTitle
    L10_2 = "Unfortunately, we have lost "
    L11_2 = L4_2
    L10_2 = L10_2 .. L11_2
    L11_2 = Config
    L11_2 = L11_2.FuneralAnnouncementBottomMessage
    L12_2 = Config
    L12_2 = L12_2.FuneralAnnouncementTime
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2)
  else
    L7_2 = L6_1
    L8_2 = L1_2
    L9_2 = A0_2
    L10_2 = "dump"
    L7_2(L8_2, L9_2, L10_2)
  end
  L7_2 = TriggerEvent
  L8_2 = "devkit_bodybagSV:notify"
  L9_2 = L1_2
  L10_2 = "You have dumped the coffin!"
  L11_2 = "success"
  L7_2(L8_2, L9_2, L10_2, L11_2)
end
L7_1(L8_1, L9_1)
L7_1 = AddEventHandler
L8_1 = "onResourceStart"
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = GetCurrentResourceName
  L1_2 = L1_2()
  if L1_2 ~= A0_2 then
    return
  end
  L1_2 = Wait
  L2_2 = 1000
  L1_2(L2_2)
  L1_2 = {}
  L2_2 = pairs
  L3_2 = GetPlayers
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L3_2()
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = Player
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    L8_2 = L8_2.state
    L8_2 = L8_2.bodybagNetId
    if L8_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L1_2
      L11_2 = L8_2
      L9_2(L10_2, L11_2)
    end
  end
  L2_2 = TriggerClientEvent
  L3_2 = "devkit_bodybag:AddBodybagTargetOptions"
  L4_2 = -1
  L5_2 = L1_2
  L2_2(L3_2, L4_2, L5_2)
end
L7_1(L8_1, L9_1)
L7_1 = AddEventHandler
L8_1 = "playerDropped"
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = source
  L2_2 = Player
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.state
  L2_2 = L2_2.bodybagNetId
  L3_2 = Player
  L4_2 = L1_2
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.state
  L3_2 = L3_2.coffinNetId
  if L2_2 then
    L4_2 = NetworkGetEntityFromNetworkId
    L5_2 = L2_2
    L4_2 = L4_2(L5_2)
    L5_2 = DoesEntityExist
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = DeleteEntity
      L6_2 = L4_2
      L5_2(L6_2)
    end
    L5_2 = Player
    L6_2 = L1_2
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2.state
    L5_2.bodybagNetId = nil
  end
  if L3_2 then
    L4_2 = NetworkGetEntityFromNetworkId
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    L5_2 = DoesEntityExist
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      L5_2 = DeleteEntity
      L6_2 = L4_2
      L5_2(L6_2)
    end
    L5_2 = Player
    L6_2 = L1_2
    L5_2 = L5_2(L6_2)
    L5_2 = L5_2.state
    L5_2.coffinNetId = nil
  end
end
L7_1(L8_1, L9_1)
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = Config
  L1_2 = L1_2.BodyBagItem
  L1_2 = L1_2.Enabled
  if not L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = Config
  L1_2 = L1_2.BodyBagItem
  L1_2 = L1_2.remove
  L2_2 = L1_1
  if "esx" == L2_2 then
    L2_2 = L0_1.GetPlayerFromId
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2.getInventoryItem
    L4_2 = Config
    L4_2 = L4_2.BodyBagItem
    L4_2 = L4_2.item
    L3_2 = L3_2(L4_2)
    L3_2 = L3_2.count
    if not L3_2 then
      L3_2 = 0
    end
    L4_2 = Config
    L4_2 = L4_2.BodyBagItem
    L4_2 = L4_2.ItemAmount
    if L3_2 >= L4_2 then
      if L1_2 then
        L4_2 = L2_2.removeInventoryItem
        L5_2 = Config
        L5_2 = L5_2.BodyBagItem
        L5_2 = L5_2.item
        L6_2 = Config
        L6_2 = L6_2.BodyBagItem
        L6_2 = L6_2.ItemAmount
        L4_2(L5_2, L6_2)
      end
      L4_2 = true
      return L4_2
    else
      L4_2 = TriggerEvent
      L5_2 = "devkit_bodybagSV:notify"
      L6_2 = A0_2
      L7_2 = Config
      L7_2 = L7_2.NotificationMessages
      L7_2 = L7_2.MissingItem
      L8_2 = "error"
      L4_2(L5_2, L6_2, L7_2, L8_2)
      L4_2 = false
      return L4_2
    end
  else
    L2_2 = L1_1
    if "qbx" ~= L2_2 then
      L2_2 = L1_1
      if "qb" ~= L2_2 then
        goto lbl_103
      end
    end
    L2_2 = L0_1.Functions
    L2_2 = L2_2.GetPlayer
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2.Functions
    L3_2 = L3_2.GetItemByName
    L4_2 = Config
    L4_2 = L4_2.BodyBagItem
    L4_2 = L4_2.item
    L3_2 = L3_2(L4_2)
    if L3_2 then
      L4_2 = L3_2.amount
      L5_2 = Config
      L5_2 = L5_2.BodyBagItem
      L5_2 = L5_2.ItemAmount
      if L4_2 >= L5_2 then
        if L1_2 then
          L4_2 = L2_2.Functions
          L4_2 = L4_2.RemoveItem
          L5_2 = Config
          L5_2 = L5_2.BodyBagItem
          L5_2 = L5_2.item
          L6_2 = Config
          L6_2 = L6_2.BodyBagItem
          L6_2 = L6_2.ItemAmount
          L4_2(L5_2, L6_2)
        end
        L4_2 = true
        return L4_2
    end
    else
      L4_2 = TriggerEvent
      L5_2 = "devkit_bodybagSV:notify"
      L6_2 = A0_2
      L7_2 = Config
      L7_2 = L7_2.NotificationMessages
      L7_2 = L7_2.MissingItem
      L8_2 = "error"
      L4_2(L5_2, L6_2, L7_2, L8_2)
      L4_2 = false
      return L4_2
    end
  end
  ::lbl_103::
  L2_2 = false
  return L2_2
end
UseBodybagItem = L7_1
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Config
  L1_2 = L1_2.BodyBagItem
  L1_2 = L1_2.Enabled
  if not L1_2 then
    return
  end
  L1_2 = Config
  L1_2 = L1_2.BodyBagItem
  L1_2 = L1_2.remove
  if not L1_2 then
    return
  end
  L1_2 = L1_1
  if "esx" == L1_2 then
    L1_2 = L0_1.GetPlayerFromId
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2.addInventoryItem
    L3_2 = Config
    L3_2 = L3_2.BodyBagItem
    L3_2 = L3_2.item
    L4_2 = Config
    L4_2 = L4_2.BodyBagItem
    L4_2 = L4_2.ItemAmount
    L2_2(L3_2, L4_2)
  else
    L1_2 = L1_1
    if "qbx" ~= L1_2 then
      L1_2 = L1_1
      if "qb" ~= L1_2 then
        goto lbl_47
      end
    end
    L1_2 = L0_1.Functions
    L1_2 = L1_2.GetPlayer
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    L2_2 = L1_2.Functions
    L2_2 = L2_2.AddItem
    L3_2 = Config
    L3_2 = L3_2.BodyBagItem
    L3_2 = L3_2.item
    L4_2 = Config
    L4_2 = L4_2.BodyBagItem
    L4_2 = L4_2.ItemAmount
    L2_2(L3_2, L4_2)
  end
  ::lbl_47::
end
ReturnBodybagItem = L7_1
L7_1 = lib
L7_1 = L7_1.callback
L7_1 = L7_1.register
L8_1 = "devkit_bodybag:isTargetBagged"
function L9_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = Player
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.state
  L2_2 = L2_2.bodybagNetId
  L3_2 = nil ~= L2_2
  return L3_2
end
L7_1(L8_1, L9_1)
L7_1 = RegisterNetEvent
L8_1 = "devkit_bodybag:serverRemoveItem"
function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = source
  if not A1_2 then
    A1_2 = 1
  end
  L3_2 = L1_1
  if "qbx" ~= L3_2 then
    L3_2 = L1_1
    if "qb" ~= L3_2 then
      goto lbl_83
    end
  end
  L3_2 = L0_1.Functions
  L3_2 = L3_2.GetPlayer
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = nil
    L5_2 = L1_1
    if "qbx" ~= L5_2 then
      L5_2 = Config
      L5_2 = L5_2.QboxHasItemFix
      if not L5_2 then
        goto lbl_36
      end
    end
    L5_2 = exports
    L5_2 = L5_2.ox_inventory
    L6_2 = L5_2
    L5_2 = L5_2.GetItemCount
    L7_2 = L2_2
    L8_2 = A0_2
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2 = A1_2 <= L5_2
    goto lbl_47
    ::lbl_36::
    L5_2 = L3_2.Functions
    L5_2 = L5_2.GetItemByName
    L6_2 = A0_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2 or L4_2
    if L5_2 then
      L6_2 = L5_2.amount
      L4_2 = A1_2 <= L6_2
    end
    ::lbl_47::
    if L4_2 then
      L5_2 = L3_2.Functions
      L5_2 = L5_2.RemoveItem
      L6_2 = A0_2
      L7_2 = A1_2
      L5_2(L6_2, L7_2)
      L5_2 = L1_1
      if "qb" == L5_2 then
        L5_2 = L0_1.Shared
        if L5_2 then
          L5_2 = L0_1.Shared
          L5_2 = L5_2.Items
          if L5_2 then
            L5_2 = TriggerClientEvent
            L6_2 = "inventory:client:ItemBox"
            L7_2 = L2_2
            L8_2 = L0_1.Shared
            L8_2 = L8_2.Items
            L8_2 = L8_2[A0_2]
            L9_2 = "remove"
            L5_2(L6_2, L7_2, L8_2, L9_2)
          end
        end
      end
    else
      L5_2 = TriggerEvent
      L6_2 = "devkit_bodybagSV:notify"
      L7_2 = L2_2
      L8_2 = "You do not have enough "
      L9_2 = A0_2
      L10_2 = "!"
      L8_2 = L8_2 .. L9_2 .. L10_2
      L9_2 = "error"
      L5_2(L6_2, L7_2, L8_2, L9_2)
      goto lbl_113
      ::lbl_83::
      L3_2 = L1_1
      if "esx" == L3_2 then
        L3_2 = L0_1.GetPlayerFromId
        L4_2 = L2_2
        L3_2 = L3_2(L4_2)
        if L3_2 then
          L4_2 = L3_2.getInventoryItem
          L5_2 = A0_2
          L4_2 = L4_2(L5_2)
          if L4_2 then
            L5_2 = L4_2.count
            if A1_2 <= L5_2 then
              L5_2 = L3_2.removeInventoryItem
              L6_2 = A0_2
              L7_2 = A1_2
              L5_2(L6_2, L7_2)
          end
          else
            L5_2 = TriggerEvent
            L6_2 = "devkit_bodybagSV:notify"
            L7_2 = L2_2
            L8_2 = "You do not have enough "
            L9_2 = A0_2
            L10_2 = "!"
            L8_2 = L8_2 .. L9_2 .. L10_2
            L9_2 = "error"
            L5_2(L6_2, L7_2, L8_2, L9_2)
          end
        end
      end
    end
  end
  ::lbl_113::
end
L7_1(L8_1, L9_1)
L7_1 = RegisterCommand
L8_1 = Config
L8_1 = L8_1.CKCommand
function L9_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2
  L4_2 = L5_1
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = TriggerEvent
    L5_2 = "devkit_bodybagSV:notify"
    L6_2 = L3_2
    L7_2 = "You are not authorized to use this command!"
    L8_2 = "error"
    L4_2(L5_2, L6_2, L7_2, L8_2)
    return
  end
  L4_2 = tonumber
  L5_2 = A1_2[1]
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = TriggerEvent
    L6_2 = "devkit_bodybagSV:notify"
    L7_2 = L3_2
    L8_2 = "Usage: /"
    L9_2 = Config
    L9_2 = L9_2.CKCommand
    L10_2 = " <id>"
    L8_2 = L8_2 .. L9_2 .. L10_2
    L9_2 = "error"
    L5_2(L6_2, L7_2, L8_2, L9_2)
    return
  end
  L5_2 = GetPlayerName
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L5_2 = TriggerEvent
    L6_2 = "devkit_bodybagSV:notify"
    L7_2 = L3_2
    L8_2 = "Invalid target ID!"
    L9_2 = "error"
    L5_2(L6_2, L7_2, L8_2, L9_2)
    return
  end
  L5_2 = L6_1
  L6_2 = L3_2
  L7_2 = L4_2
  L8_2 = "ck"
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = TriggerEvent
  L6_2 = "devkit_bodybagSV:notify"
  L7_2 = L3_2
  L8_2 = "Player has been CKed."
  L9_2 = "success"
  L5_2(L6_2, L7_2, L8_2, L9_2)
end
L7_1(L8_1, L9_1)
