local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1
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
function L3_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = RequestScaleformMovie
  L5_2 = "breaking_news"
  L4_2 = L4_2(L5_2)
  while true do
    L5_2 = HasScaleformMovieLoaded
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      break
    end
    L5_2 = Wait
    L6_2 = 10
    L5_2(L6_2)
  end
  if not A0_2 then
    L5_2 = Config
    A0_2 = L5_2.FuneralAnnouncementTitle
  end
  if not A1_2 then
    L5_2 = Config
    A1_2 = L5_2.FuneralAnnouncementMessage
  end
  if not A2_2 then
    L5_2 = Config
    A2_2 = L5_2.FuneralAnnouncementBottomMessage
  end
  if not A3_2 then
    L5_2 = Config
    A3_2 = L5_2.FuneralAnnouncementTime
  end
  L5_2 = PushScaleformMovieFunction
  L6_2 = L4_2
  L7_2 = "breaking_news"
  L5_2(L6_2, L7_2)
  L5_2 = PopScaleformMovieFunctionVoid
  L5_2()
  L5_2 = BeginScaleformMovieMethod
  L6_2 = L4_2
  L7_2 = "SET_TEXT"
  L5_2(L6_2, L7_2)
  L5_2 = PushScaleformMovieMethodParameterString
  L6_2 = A1_2
  L5_2(L6_2)
  L5_2 = PushScaleformMovieMethodParameterString
  L6_2 = A2_2
  L5_2(L6_2)
  L5_2 = EndScaleformMovieMethod
  L5_2()
  L5_2 = BeginScaleformMovieMethod
  L6_2 = L4_2
  L7_2 = "SET_SCROLL_TEXT"
  L5_2(L6_2, L7_2)
  L5_2 = PushScaleformMovieMethodParameterInt
  L6_2 = 0
  L5_2(L6_2)
  L5_2 = PushScaleformMovieMethodParameterInt
  L6_2 = 0
  L5_2(L6_2)
  L5_2 = PushScaleformMovieMethodParameterString
  L6_2 = A0_2
  L5_2(L6_2)
  L5_2 = EndScaleformMovieMethod
  L5_2()
  L5_2 = BeginScaleformMovieMethod
  L6_2 = L4_2
  L7_2 = "DISPLAY_SCROLL_TEXT"
  L5_2(L6_2, L7_2)
  L5_2 = PushScaleformMovieMethodParameterInt
  L6_2 = 0
  L5_2(L6_2)
  L5_2 = PushScaleformMovieMethodParameterInt
  L6_2 = 0
  L5_2(L6_2)
  L5_2 = EndScaleformMovieMethod
  L5_2()
  L5_2 = Citizen
  L5_2 = L5_2.CreateThread
  function L6_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = A3_2
    L0_3 = L0_3 * 1000
    L1_3 = GetGameTimer
    L1_3 = L1_3()
    while true do
      L2_3 = GetGameTimer
      L2_3 = L2_3()
      L2_3 = L2_3 - L1_3
      if not (L0_3 > L2_3) then
        break
      end
      L2_3 = DrawScaleformMovieFullscreen
      L3_3 = L4_2
      L4_3 = 255
      L5_3 = 255
      L6_3 = 255
      L7_3 = 255
      L2_3(L3_3, L4_3, L5_3, L6_3, L7_3)
      L2_3 = Citizen
      L2_3 = L2_3.Wait
      L3_3 = 0
      L2_3(L3_3)
    end
  end
  L5_2(L6_2)
end
function L4_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = TriggerServerEvent
  L5_2 = "devkit_bodybag:Server:Broadcast"
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
end
L5_1 = RegisterNetEvent
L6_1 = "devkit_bodybag:Client:Broadcast"
L5_1(L6_1)
L5_1 = AddEventHandler
L6_1 = "devkit_bodybag:Client:Broadcast"
function L7_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L3_1
  L5_2 = A0_2
  L6_2 = A1_2
  L7_2 = A2_2
  L8_2 = A3_2
  L4_2(L5_2, L6_2, L7_2, L8_2)
end
L5_1(L6_1, L7_1)
L5_1 = false
L6_1 = false
L7_1 = Config
L7_1 = L7_1.DumpLocations
L7_1 = L7_1.enabled
if L7_1 then
  L7_1 = Config
  L7_1 = L7_1.System
  if "textui" == L7_1 then
    L7_1 = pairs
    L8_1 = Config
    L8_1 = L8_1.DumpLocations
    L8_1 = L8_1.locations
    L7_1, L8_1, L9_1, L10_1 = L7_1(L8_1)
    for L11_1, L12_1 in L7_1, L8_1, L9_1, L10_1 do
      L13_1 = lib
      L13_1 = L13_1.zones
      L13_1 = L13_1.sphere
      L14_1 = {}
      L15_1 = L12_1.coords
      L14_1.coords = L15_1
      L15_1 = L12_1.radius
      L14_1.radius = L15_1
      L15_1 = Config
      L15_1 = L15_1.Debug
      L14_1.debug = L15_1
      function L15_1()
        local L0_2, L1_2
        L0_2 = true
        L5_1 = L0_2
        L0_2 = Config
        L0_2 = L0_2.ShowTextUI
        L1_2 = "[E] Dump Body"
        L0_2(L1_2)
      end
      L14_1.onEnter = L15_1
      function L15_1()
        local L0_2, L1_2
        L0_2 = false
        L5_1 = L0_2
        L0_2 = Config
        L0_2 = L0_2.HideTextUI
        L0_2()
      end
      L14_1.onExit = L15_1
      L13_1(L14_1)
    end
    L7_1 = CreateThread
    function L8_1()
      local L0_2, L1_2, L2_2
      while true do
        L0_2 = Wait
        L1_2 = 0
        L0_2(L1_2)
        L0_2 = L5_1
        if L0_2 then
          L0_2 = IsControlJustReleased
          L1_2 = 0
          L2_2 = 38
          L0_2 = L0_2(L1_2, L2_2)
          if L0_2 then
            L0_2 = attemptDumpBodyBag
            L0_2()
          end
        end
      end
    end
    L7_1(L8_1)
  else
    L7_1 = Config
    L7_1 = L7_1.System
    if "qb-target" == L7_1 then
      L7_1 = pairs
      L8_1 = Config
      L8_1 = L8_1.DumpLocations
      L8_1 = L8_1.locations
      L7_1, L8_1, L9_1, L10_1 = L7_1(L8_1)
      for L11_1, L12_1 in L7_1, L8_1, L9_1, L10_1 do
        L13_1 = exports
        L13_1 = L13_1["qb-target"]
        L14_1 = L13_1
        L13_1 = L13_1.AddCircleZone
        L15_1 = L11_1
        L16_1 = L12_1.coords
        L17_1 = L12_1.radius
        L18_1 = {}
        L18_1.name = L11_1
        L19_1 = Config
        L19_1 = L19_1.Debug
        L18_1.debugPoly = L19_1
        L19_1 = {}
        L20_1 = {}
        L21_1 = {}
        L21_1.type = "client"
        L21_1.event = "devkit_bodybag:dumpBodyBag"
        L21_1.icon = "fas fa-dumpster"
        L21_1.label = "Dump Body Bag"
        L20_1[1] = L21_1
        L19_1.options = L20_1
        L20_1 = L12_1.radius
        L19_1.distance = L20_1
        L13_1(L14_1, L15_1, L16_1, L17_1, L18_1, L19_1)
      end
    else
      L7_1 = Config
      L7_1 = L7_1.System
      if "ox_target" == L7_1 then
        L7_1 = pairs
        L8_1 = Config
        L8_1 = L8_1.DumpLocations
        L8_1 = L8_1.locations
        L7_1, L8_1, L9_1, L10_1 = L7_1(L8_1)
        for L11_1, L12_1 in L7_1, L8_1, L9_1, L10_1 do
          L13_1 = exports
          L13_1 = L13_1.ox_target
          L14_1 = L13_1
          L13_1 = L13_1.addSphereZone
          L15_1 = {}
          L15_1.name = L11_1
          L16_1 = L12_1.coords
          L15_1.coords = L16_1
          L16_1 = L12_1.radius
          L15_1.radius = L16_1
          L16_1 = Config
          L16_1 = L16_1.Debug
          L15_1.debug = L16_1
          L16_1 = {}
          L17_1 = {}
          L17_1.event = "devkit_bodybag:dumpBodyBag"
          L17_1.icon = "fas fa-dumpster"
          L17_1.label = "Dump Body Bag"
          L18_1 = L12_1.radius
          L17_1.distance = L18_1
          L16_1[1] = L17_1
          L15_1.options = L16_1
          L13_1(L14_1, L15_1)
        end
      end
    end
  end
end
L7_1 = Config
L7_1 = L7_1.BuryLocations
L7_1 = L7_1.enabled
if L7_1 then
  L7_1 = Config
  L7_1 = L7_1.System
  if "textui" == L7_1 then
    L7_1 = pairs
    L8_1 = Config
    L8_1 = L8_1.BuryLocations
    L8_1 = L8_1.locations
    L7_1, L8_1, L9_1, L10_1 = L7_1(L8_1)
    for L11_1, L12_1 in L7_1, L8_1, L9_1, L10_1 do
      L13_1 = lib
      L13_1 = L13_1.zones
      L13_1 = L13_1.sphere
      L14_1 = {}
      L15_1 = L12_1.coords
      L14_1.coords = L15_1
      L15_1 = L12_1.radius
      L14_1.radius = L15_1
      L15_1 = Config
      L15_1 = L15_1.Debug
      L14_1.debug = L15_1
      function L15_1()
        local L0_2, L1_2
        L0_2 = true
        L6_1 = L0_2
        L0_2 = Config
        L0_2 = L0_2.ShowTextUI
        L1_2 = "[E] Bury the body"
        L0_2(L1_2)
      end
      L14_1.onEnter = L15_1
      function L15_1()
        local L0_2, L1_2
        L0_2 = false
        L6_1 = L0_2
        L0_2 = Config
        L0_2 = L0_2.HideTextUI
        L0_2()
      end
      L14_1.onExit = L15_1
      L13_1(L14_1)
    end
    L7_1 = CreateThread
    function L8_1()
      local L0_2, L1_2, L2_2
      while true do
        L0_2 = Wait
        L1_2 = 0
        L0_2(L1_2)
        L0_2 = L6_1
        if L0_2 then
          L0_2 = IsControlJustPressed
          L1_2 = 0
          L2_2 = 38
          L0_2 = L0_2(L1_2, L2_2)
          if L0_2 then
            L0_2 = attemptBuryBody
            L0_2()
          end
        end
      end
    end
    L7_1(L8_1)
  else
    L7_1 = Config
    L7_1 = L7_1.System
    if "qb-target" == L7_1 then
      L7_1 = pairs
      L8_1 = Config
      L8_1 = L8_1.BuryLocations
      L8_1 = L8_1.locations
      L7_1, L8_1, L9_1, L10_1 = L7_1(L8_1)
      for L11_1, L12_1 in L7_1, L8_1, L9_1, L10_1 do
        L13_1 = exports
        L13_1 = L13_1["qb-target"]
        L14_1 = L13_1
        L13_1 = L13_1.AddCircleZone
        L15_1 = L11_1
        L16_1 = L12_1.coords
        L17_1 = L12_1.radius
        L18_1 = {}
        L18_1.name = L11_1
        L19_1 = Config
        L19_1 = L19_1.Debug
        L18_1.debugPoly = L19_1
        L19_1 = {}
        L20_1 = {}
        L21_1 = {}
        L21_1.type = "client"
        L21_1.event = "devkit_bodybag:burybody"
        L21_1.icon = "fas fa-cross"
        L21_1.label = "Bury the body"
        L20_1[1] = L21_1
        L19_1.options = L20_1
        L20_1 = L12_1.radius
        L19_1.distance = L20_1
        L13_1(L14_1, L15_1, L16_1, L17_1, L18_1, L19_1)
      end
    else
      L7_1 = Config
      L7_1 = L7_1.System
      if "ox_target" == L7_1 then
        L7_1 = pairs
        L8_1 = Config
        L8_1 = L8_1.BuryLocations
        L8_1 = L8_1.locations
        L7_1, L8_1, L9_1, L10_1 = L7_1(L8_1)
        for L11_1, L12_1 in L7_1, L8_1, L9_1, L10_1 do
          L13_1 = exports
          L13_1 = L13_1.ox_target
          L14_1 = L13_1
          L13_1 = L13_1.addSphereZone
          L15_1 = {}
          L15_1.name = L11_1
          L16_1 = L12_1.coords
          L15_1.coords = L16_1
          L16_1 = L12_1.radius
          L15_1.radius = L16_1
          L16_1 = Config
          L16_1 = L16_1.Debug
          L15_1.debug = L16_1
          L16_1 = {}
          L17_1 = {}
          L17_1.event = "devkit_bodybag:burybody"
          L17_1.icon = "fas fa-cross"
          L17_1.label = "Bury the body"
          L18_1 = L12_1.radius
          L17_1.distance = L18_1
          L16_1[1] = L17_1
          L15_1.options = L16_1
          L13_1(L14_1, L15_1)
        end
      end
    end
  end
end
L7_1 = RegisterNetEvent
L8_1 = "devkit_bodybag:burybody"
function L9_1()
  local L0_2, L1_2
  L0_2 = attemptBuryBody
  L0_2()
end
L7_1(L8_1, L9_1)
function L7_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L0_2 = PlayerPedId
  L0_2 = L0_2()
  L1_2 = GetEntityCoords
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  L2_2 = getClosestPlayerWithin
  L3_2 = Config
  L3_2 = L3_2.CheckDistance
  L2_2, L3_2 = L2_2(L3_2)
  if not L2_2 then
    L4_2 = Config
    L4_2 = L4_2.Notify
    L5_2 = "No player nearby to bury!"
    L6_2 = "error"
    L4_2(L5_2, L6_2)
    return
  end
  L4_2 = GetPlayerServerId
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = lib
  L5_2 = L5_2.callback
  L5_2 = L5_2.await
  L6_2 = "devkit_bodybag:isTargetBagged"
  L7_2 = false
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    L6_2 = Config
    L6_2 = L6_2.Notify
    L7_2 = "That player is not in a bodybag!"
    L8_2 = "error"
    L6_2(L7_2, L8_2)
    return
  end
  L6_2 = Config
  L6_2 = L6_2.Shovel
  L6_2 = L6_2.required
  if L6_2 then
    L6_2 = HasRequiredItem
    L7_2 = Config
    L7_2 = L7_2.Shovel
    L7_2 = L7_2.item
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      L7_2 = Config
      L7_2 = L7_2.Notify
      L8_2 = "You need a shovel!"
      L9_2 = "error"
      L7_2(L8_2, L9_2)
      return
    end
  end
  L6_2 = lib
  L6_2 = L6_2.progressBar
  L7_2 = {}
  L8_2 = Config
  L8_2 = L8_2.Burying
  L8_2 = L8_2.time
  L7_2.duration = L8_2
  L8_2 = Config
  L8_2 = L8_2.Burying
  L8_2 = L8_2.label
  L7_2.label = L8_2
  L8_2 = Config
  L8_2 = L8_2.Burying
  L8_2 = L8_2.useWhileDead
  L7_2.useWhileDead = L8_2
  L8_2 = Config
  L8_2 = L8_2.Burying
  L8_2 = L8_2.canCancel
  L7_2.canCancel = L8_2
  L8_2 = Config
  L8_2 = L8_2.Burying
  L8_2 = L8_2.anim
  L7_2.anim = L8_2
  L8_2 = Config
  L8_2 = L8_2.Burying
  L8_2 = L8_2.prop
  L7_2.prop = L8_2
  L8_2 = Config
  L8_2 = L8_2.Burying
  L8_2 = L8_2.disable
  L7_2.disable = L8_2
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L7_2 = Config
    L7_2 = L7_2.Notify
    L8_2 = "Bury was canceled."
    L9_2 = "error"
    L7_2(L8_2, L9_2)
    return
  end
  L7_2 = TriggerServerEvent
  L8_2 = "devkit_bodybag:serverBuryPlayer"
  L9_2 = L4_2
  L7_2(L8_2, L9_2)
  L7_2 = Config
  L7_2 = L7_2.Notify
  L8_2 = "You have buried the body."
  L9_2 = "success"
  L7_2(L8_2, L9_2)
end
attemptBuryBody = L7_1
L7_1 = RegisterNetEvent
L8_1 = "devkit_bodybag:dumpBodyBag"
function L9_1()
  local L0_2, L1_2
  L0_2 = attemptDumpBodyBag
  L0_2()
end
L7_1(L8_1, L9_1)
function L7_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L0_2 = PlayerPedId
  L0_2 = L0_2()
  L1_2 = GetEntityCoords
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  L2_2 = getClosestPlayerWithin
  L3_2 = Config
  L3_2 = L3_2.CheckDistance
  L2_2, L3_2 = L2_2(L3_2)
  if not L2_2 then
    L4_2 = Config
    L4_2 = L4_2.Notify
    L5_2 = "No player nearby to dump!"
    L6_2 = "error"
    L4_2(L5_2, L6_2)
    return
  end
  L4_2 = GetPlayerServerId
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = lib
  L5_2 = L5_2.callback
  L5_2 = L5_2.await
  L6_2 = "devkit_bodybag:isTargetBagged"
  L7_2 = false
  L8_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if not L5_2 then
    L6_2 = Config
    L6_2 = L6_2.Notify
    L7_2 = "That player is not in a bodybag!"
    L8_2 = "error"
    L6_2(L7_2, L8_2)
    return
  end
  L6_2 = Config
  L6_2 = L6_2.CoffinItem
  L6_2 = L6_2.required
  if L6_2 then
    L6_2 = HasRequiredItem
    L7_2 = Config
    L7_2 = L7_2.CoffinItem
    L7_2 = L7_2.item
    L6_2 = L6_2(L7_2)
    if not L6_2 then
      L7_2 = Config
      L7_2 = L7_2.Notify
      L8_2 = "You need a coffin to dump the body!"
      L9_2 = "error"
      L7_2(L8_2, L9_2)
      return
    end
  end
  L6_2 = lib
  L6_2 = L6_2.progressBar
  L7_2 = {}
  L8_2 = Config
  L8_2 = L8_2.Coffin
  L8_2 = L8_2.time
  L7_2.duration = L8_2
  L8_2 = Config
  L8_2 = L8_2.Coffin
  L8_2 = L8_2.label
  L7_2.label = L8_2
  L8_2 = Config
  L8_2 = L8_2.Coffin
  L8_2 = L8_2.useWhileDead
  L7_2.useWhileDead = L8_2
  L8_2 = Config
  L8_2 = L8_2.Coffin
  L8_2 = L8_2.canCancel
  L7_2.canCancel = L8_2
  L8_2 = Config
  L8_2 = L8_2.Coffin
  L8_2 = L8_2.anim
  L7_2.anim = L8_2
  L8_2 = Config
  L8_2 = L8_2.Coffin
  L8_2 = L8_2.disable
  L7_2.disable = L8_2
  L6_2 = L6_2(L7_2)
  if not L6_2 then
    L7_2 = Config
    L7_2 = L7_2.Notify
    L8_2 = "Dump canceled."
    L9_2 = "error"
    L7_2(L8_2, L9_2)
    return
  end
  L7_2 = TriggerServerEvent
  L8_2 = "devkit_bodybag:serverReplaceWithCoffin"
  L9_2 = L4_2
  L7_2(L8_2, L9_2)
  L7_2 = Wait
  L8_2 = 1000
  L7_2(L8_2)
  L7_2 = lib
  L7_2 = L7_2.progressBar
  L8_2 = {}
  L9_2 = Config
  L9_2 = L9_2.PushCoffin
  L9_2 = L9_2.time
  L8_2.duration = L9_2
  L9_2 = Config
  L9_2 = L9_2.PushCoffin
  L9_2 = L9_2.label
  L8_2.label = L9_2
  L9_2 = Config
  L9_2 = L9_2.PushCoffin
  L9_2 = L9_2.useWhileDead
  L8_2.useWhileDead = L9_2
  L9_2 = Config
  L9_2 = L9_2.PushCoffin
  L9_2 = L9_2.canCancel
  L8_2.canCancel = L9_2
  L9_2 = Config
  L9_2 = L9_2.PushCoffin
  L9_2 = L9_2.anim
  L8_2.anim = L9_2
  L9_2 = Config
  L9_2 = L9_2.PushCoffin
  L9_2 = L9_2.disable
  L8_2.disable = L9_2
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L8_2 = Config
    L8_2 = L8_2.Notify
    L9_2 = "Dump canceled."
    L10_2 = "error"
    L8_2(L9_2, L10_2)
    return
  end
  L8_2 = TriggerServerEvent
  L9_2 = "devkit_bodybag:serverFinishDump"
  L10_2 = L4_2
  L8_2(L9_2, L10_2)
end
attemptDumpBodyBag = L7_1
L7_1 = RegisterNetEvent
L8_1 = "devkit_bodybag:AddBodybag"
function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = IsNetworkIdValid
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = NetworkGetEntityFromNetworkId
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = DoesEntityExist
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = OnBodybagCreated
  L3_2 = L1_2
  L2_2(L3_2)
end
L7_1(L8_1, L9_1)
L7_1 = RegisterNetEvent
L8_1 = "devkit_bodybag:AddBodybagTargetOptions"
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = RemoveInvalidNetworkIds
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = #L1_2
  if 0 == L2_2 then
    return
  end
  L2_2 = Wait
  L3_2 = 100
  L2_2(L3_2)
  L2_2 = ipairs
  L3_2 = L1_2
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = NetworkGetEntityFromNetworkId
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    L9_2 = DoesEntityExist
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L9_2 = NetworkGetEntityOwner
      L10_2 = L8_2
      L9_2 = L9_2(L10_2)
      L10_2 = PlayerId
      L10_2 = L10_2()
      if L9_2 == L10_2 then
        L9_2 = PlaceObjectOnGroundProperly
        L10_2 = L8_2
        L9_2(L10_2)
      end
      L9_2 = FreezeEntityPosition
      L10_2 = L8_2
      L11_2 = true
      L9_2(L10_2, L11_2)
    end
  end
  L2_2 = AddRemoveBodybagOption
  L3_2 = L1_2
  L2_2(L3_2)
end
L7_1(L8_1, L9_1)
L7_1 = RegisterNetEvent
L8_1 = "devkit_bodybag:RemoveBodybag"
function L9_1()
  local L0_2, L1_2
  L0_2 = OnBodybagRemoved
  L0_2()
end
L7_1(L8_1, L9_1)
L7_1 = RegisterNetEvent
L8_1 = "devkit_bodybag:RemoveBodybagCoffin"
function L9_1()
  local L0_2, L1_2
  L0_2 = OnBodybagCoffinRemoved
  L0_2()
end
L7_1(L8_1, L9_1)
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = SetEntityVisible
  L2_2 = PlayerPedId
  L2_2 = L2_2()
  L3_2 = false
  L4_2 = 0
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = SetEntityCollision
  L2_2 = PlayerPedId
  L2_2 = L2_2()
  L3_2 = false
  L4_2 = true
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = FreezeEntityPosition
  L2_2 = PlayerPedId
  L2_2 = L2_2()
  L3_2 = true
  L1_2(L2_2, L3_2)
end
OnBodybagCreated = L7_1
function L7_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = SetEntityCollision
  L1_2 = PlayerPedId
  L1_2 = L1_2()
  L2_2 = true
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = SetEntityVisible
  L1_2 = PlayerPedId
  L1_2 = L1_2()
  L2_2 = true
  L3_2 = 0
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = FreezeEntityPosition
  L1_2 = PlayerPedId
  L1_2 = L1_2()
  L2_2 = false
  L0_2(L1_2, L2_2)
end
OnBodybagRemoved = L7_1
function L7_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = SetEntityCollision
  L1_2 = PlayerPedId
  L1_2 = L1_2()
  L2_2 = true
  L3_2 = true
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = SetEntityVisible
  L1_2 = PlayerPedId
  L1_2 = L1_2()
  L2_2 = false
  L3_2 = 0
  L0_2(L1_2, L2_2, L3_2)
  L0_2 = FreezeEntityPosition
  L1_2 = PlayerPedId
  L1_2 = L1_2()
  L2_2 = false
  L0_2(L1_2, L2_2)
end
OnBodybagCoffinRemoved = L7_1
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = GetResourceState
  L2_2 = "ox_target"
  L1_2 = L1_2(L2_2)
  if "started" == L1_2 then
    L1_2 = exports
    L1_2 = L1_2.ox_target
    L2_2 = L1_2
    L1_2 = L1_2.addEntity
    L3_2 = A0_2
    L4_2 = {}
    L5_2 = {}
    L5_2.icon = "fas fa-trash-can-arrow-up"
    L6_2 = Config
    L6_2 = L6_2.NotificationMessages
    L6_2 = L6_2.BodybagRemove
    L5_2.label = L6_2
    L6_2 = Config
    L6_2 = L6_2.Distance
    L5_2.distance = L6_2
    function L6_2(A0_3)
      local L1_3, L2_3
      L1_3 = AttemptRemoveBodybag
      L2_3 = A0_3.entity
      L1_3(L2_3)
    end
    L5_2.onSelect = L6_2
    L4_2[1] = L5_2
    L1_2(L2_2, L3_2, L4_2)
    return
  end
  L1_2 = GetResourceState
  L2_2 = "qb-target"
  L1_2 = L1_2(L2_2)
  if "started" == L1_2 then
    L1_2 = exports
    L1_2 = L1_2["qb-target"]
    L2_2 = L1_2
    L1_2 = L1_2.AddTargetEntity
    L3_2 = A0_2
    L4_2 = {}
    L5_2 = {}
    L6_2 = {}
    L6_2.icon = "fas fa-trash-can-arrow-up"
    L7_2 = Config
    L7_2 = L7_2.NotificationMessages
    L7_2 = L7_2.BodybagRemove
    L6_2.label = L7_2
    function L7_2(A0_3)
      local L1_3, L2_3
      L1_3 = AttemptRemoveBodybag
      L2_3 = A0_3
      L1_3(L2_3)
    end
    L6_2.action = L7_2
    L5_2[1] = L6_2
    L4_2.options = L5_2
    L5_2 = Config
    L5_2 = L5_2.Distance
    L4_2.distance = L5_2
    L1_2(L2_2, L3_2, L4_2)
    return
  end
end
AddRemoveBodybagOption = L7_1
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = NetworkGetNetworkIdFromEntity
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = lib
  L2_2 = L2_2.progressBar
  L3_2 = {}
  L4_2 = Config
  L4_2 = L4_2.RemoveBodyBag
  L4_2 = L4_2.time
  L3_2.duration = L4_2
  L4_2 = Config
  L4_2 = L4_2.RemoveBodyBag
  L4_2 = L4_2.label
  L3_2.label = L4_2
  L4_2 = Config
  L4_2 = L4_2.RemoveBodyBag
  L4_2 = L4_2.useWhileDead
  L3_2.useWhileDead = L4_2
  L4_2 = Config
  L4_2 = L4_2.RemoveBodyBag
  L4_2 = L4_2.canCancel
  L3_2.canCancel = L4_2
  L4_2 = Config
  L4_2 = L4_2.RemoveBodyBag
  L4_2 = L4_2.anim
  L3_2.anim = L4_2
  L4_2 = Config
  L4_2 = L4_2.RemoveBodyBag
  L4_2 = L4_2.disable
  L3_2.disable = L4_2
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = Config
    L3_2 = L3_2.Notify
    L4_2 = "Stopped Un-Bagging."
    L5_2 = "error"
    L3_2(L4_2, L5_2)
    return
  end
  L3_2 = TriggerServerEvent
  L4_2 = "devkit_bodybag:AttemptRemoveBodybag"
  L5_2 = L1_2
  L3_2(L4_2, L5_2)
end
AttemptRemoveBodybag = L7_1
L7_1 = RegisterNetEvent
L8_1 = "devkit_bodybag:UseBodybagItem"
function L9_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L0_2 = PlayerPedId
  L0_2 = L0_2()
  L1_2 = GetEntityCoords
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  L2_2 = getClosestPlayerWithin
  L3_2 = Config
  L3_2 = L3_2.CheckDistance
  L2_2, L3_2 = L2_2(L3_2)
  if not L2_2 then
    L4_2 = Config
    L4_2 = L4_2.Notify
    L5_2 = "No player nearby!"
    L6_2 = "error"
    L4_2(L5_2, L6_2)
    return
  end
  L4_2 = GetPlayerPed
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = GetPlayerServerId
  L6_2 = L2_2
  L5_2 = L5_2(L6_2)
  L6_2 = GetPlayerServerId
  L7_2 = PlayerId
  L7_2, L8_2, L9_2, L10_2 = L7_2()
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
  if L5_2 == L6_2 then
    L6_2 = Config
    L6_2 = L6_2.Notify
    L7_2 = "No dead player nearby."
    L8_2 = "error"
    L6_2(L7_2, L8_2)
    return
  end
  L6_2 = IsPedDeadOrDying
  L7_2 = L4_2
  L8_2 = true
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = GetResourceState
  L8_2 = "wasabi_ambulance"
  L7_2 = L7_2(L8_2)
  if "started" == L7_2 then
    L7_2 = exports
    L7_2 = L7_2.wasabi_ambulance
    L8_2 = L7_2
    L7_2 = L7_2.isPlayerDead
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
  else
    L7_2 = GetResourceState
    L8_2 = "ak47_ambulancejob"
    L7_2 = L7_2(L8_2)
    if "started" == L7_2 then
      L7_2 = exports
      L7_2 = L7_2.ak47_ambulancejob
      L8_2 = L7_2
      L7_2 = L7_2.IsPlayerDead
      L9_2 = L5_2
      L7_2 = L7_2(L8_2, L9_2)
      L6_2 = L7_2
    else
      L7_2 = GetResourceState
      L8_2 = "ak47_qb_ambulancejob"
      L7_2 = L7_2(L8_2)
      if "started" == L7_2 then
        L7_2 = exports
        L7_2 = L7_2.ak47_qb_ambulancejob
        L8_2 = L7_2
        L7_2 = L7_2.IsPlayerDead
        L9_2 = L5_2
        L7_2 = L7_2(L8_2, L9_2)
        L6_2 = L7_2
      else
        L7_2 = GetResourceState
        L8_2 = "esx_ambulancejob"
        L7_2 = L7_2(L8_2)
        if "started" == L7_2 then
          L7_2 = IsEntityDead
          L8_2 = L4_2
          L7_2 = L7_2(L8_2)
          L6_2 = L7_2
        end
      end
    end
  end
  if not L6_2 then
    L7_2 = Config
    L7_2 = L7_2.Notify
    L8_2 = "That player is not dead."
    L9_2 = "error"
    L7_2(L8_2, L9_2)
    return
  end
  L7_2 = lib
  L7_2 = L7_2.progressBar
  L8_2 = {}
  L9_2 = Config
  L9_2 = L9_2.BodyBag
  L9_2 = L9_2.time
  L8_2.duration = L9_2
  L9_2 = Config
  L9_2 = L9_2.BodyBag
  L9_2 = L9_2.label
  L8_2.label = L9_2
  L9_2 = Config
  L9_2 = L9_2.BodyBag
  L9_2 = L9_2.useWhileDead
  L8_2.useWhileDead = L9_2
  L9_2 = Config
  L9_2 = L9_2.BodyBag
  L9_2 = L9_2.canCancel
  L8_2.canCancel = L9_2
  L9_2 = Config
  L9_2 = L9_2.BodyBag
  L9_2 = L9_2.anim
  L8_2.anim = L9_2
  L9_2 = Config
  L9_2 = L9_2.BodyBag
  L9_2 = L9_2.disable
  L8_2.disable = L9_2
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L8_2 = Config
    L8_2 = L8_2.Notify
    L9_2 = "Stopped Bagging."
    L10_2 = "error"
    L8_2(L9_2, L10_2)
    return
  end
  L8_2 = TriggerServerEvent
  L9_2 = "devkit_bodybag:AttemptUseBodybag"
  L10_2 = L5_2
  L8_2(L9_2, L10_2)
end
L7_1(L8_1, L9_1)
L7_1 = RegisterNetEvent
L8_1 = "devkit_bodybag:useBodyBagGulag"
function L9_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = PlayerPedId
  L0_2 = L0_2()
  L1_2 = GetEntityCoords
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  L2_2 = getClosestPlayerWithin
  L3_2 = Config
  L3_2 = L3_2.CheckDistance
  L2_2, L3_2 = L2_2(L3_2)
  if not L2_2 then
    L4_2 = Config
    L4_2 = L4_2.Notify
    L5_2 = "No player nearby!"
    L6_2 = "error"
    L4_2(L5_2, L6_2)
    return
  end
  L4_2 = GetPlayerPed
  L5_2 = L2_2
  L4_2 = L4_2(L5_2)
  L5_2 = GetPlayerServerId
  L6_2 = L2_2
  L5_2 = L5_2(L6_2)
  L6_2 = GetPlayerServerId
  L7_2 = PlayerId
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L7_2()
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  if L5_2 == L6_2 then
    L6_2 = Config
    L6_2 = L6_2.Notify
    L7_2 = "No dead player nearby."
    L8_2 = "error"
    L6_2(L7_2, L8_2)
    return
  end
  L6_2 = IsPedDeadOrDying
  L7_2 = L4_2
  L8_2 = true
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = GetResourceState
  L8_2 = "wasabi_ambulance"
  L7_2 = L7_2(L8_2)
  if "started" == L7_2 then
    L7_2 = exports
    L7_2 = L7_2.wasabi_ambulance
    L8_2 = L7_2
    L7_2 = L7_2.isPlayerDead
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L6_2 = L7_2
  else
    L7_2 = GetResourceState
    L8_2 = "ak47_ambulancejob"
    L7_2 = L7_2(L8_2)
    if "started" == L7_2 then
      L7_2 = exports
      L7_2 = L7_2.ak47_ambulancejob
      L8_2 = L7_2
      L7_2 = L7_2.IsPlayerDead
      L9_2 = L5_2
      L7_2 = L7_2(L8_2, L9_2)
      L6_2 = L7_2
    else
      L7_2 = GetResourceState
      L8_2 = "ak47_qb_ambulancejob"
      L7_2 = L7_2(L8_2)
      if "started" == L7_2 then
        L7_2 = exports
        L7_2 = L7_2.ak47_qb_ambulancejob
        L8_2 = L7_2
        L7_2 = L7_2.IsPlayerDead
        L9_2 = L5_2
        L7_2 = L7_2(L8_2, L9_2)
        L6_2 = L7_2
      else
        L7_2 = GetResourceState
        L8_2 = "esx_ambulancejob"
        L7_2 = L7_2(L8_2)
        if "started" == L7_2 then
          L7_2 = IsEntityDead
          L8_2 = L4_2
          L7_2 = L7_2(L8_2)
          L6_2 = L7_2
        end
      end
    end
  end
  if not L6_2 then
    L7_2 = Config
    L7_2 = L7_2.Notify
    L8_2 = "That player is not dead."
    L9_2 = "error"
    L7_2(L8_2, L9_2)
    return
  end
  L7_2 = lib
  L7_2 = L7_2.progressBar
  L8_2 = {}
  L9_2 = Config
  L9_2 = L9_2.BodyBag
  L9_2 = L9_2.time
  L8_2.duration = L9_2
  L9_2 = Config
  L9_2 = L9_2.BodyBag
  L9_2 = L9_2.label
  L8_2.label = L9_2
  L9_2 = Config
  L9_2 = L9_2.BodyBag
  L9_2 = L9_2.useWhileDead
  L8_2.useWhileDead = L9_2
  L9_2 = Config
  L9_2 = L9_2.BodyBag
  L9_2 = L9_2.canCancel
  L8_2.canCancel = L9_2
  L9_2 = Config
  L9_2 = L9_2.BodyBag
  L9_2 = L9_2.anim
  L8_2.anim = L9_2
  L9_2 = Config
  L9_2 = L9_2.BodyBag
  L9_2 = L9_2.disable
  L8_2.disable = L9_2
  L7_2 = L7_2(L8_2)
  if not L7_2 then
    L8_2 = Config
    L8_2 = L8_2.Notify
    L9_2 = "Stopped Bagging."
    L10_2 = "error"
    L8_2(L9_2, L10_2)
    return
  end
  L8_2 = TriggerServerEvent
  L9_2 = "devkit_bodybag:bagAndGulag"
  L10_2 = GetPlayerServerId
  L11_2 = PlayerId
  L11_2, L12_2, L13_2 = L11_2()
  L10_2 = L10_2(L11_2, L12_2, L13_2)
  L11_2 = L5_2
  L12_2 = Config
  L12_2 = L12_2.GulagTime
  L13_2 = "Body Bagged"
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
end
L7_1(L8_1, L9_1)
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1
  if "esx" == L1_2 then
    L1_2 = L0_1.GetPlayerData
    L1_2 = L1_2()
    if L1_2 then
      L2_2 = L1_2.inventory
      if L2_2 then
        L2_2 = ipairs
        L3_2 = L1_2.inventory
        L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
        for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
          L8_2 = L7_2.name
          if L8_2 == A0_2 then
            L8_2 = L7_2.count
            if L8_2 then
              L8_2 = L7_2.count
              if L8_2 > 0 then
                L8_2 = true
                return L8_2
              end
            end
          end
        end
      end
    end
    L2_2 = false
    return L2_2
  else
    L1_2 = L1_1
    if "qbx" == L1_2 then
      L1_2 = exports
      L1_2 = L1_2.ox_inventory
      L2_2 = L1_2
      L1_2 = L1_2.GetItemCount
      L3_2 = A0_2
      L1_2 = L1_2(L2_2, L3_2)
      L1_2 = L1_2 > 0
      return L1_2
    else
      L1_2 = L1_1
      if "qb" == L1_2 then
        L1_2 = Config
        L1_2 = L1_2.QboxHasItemFix
        if L1_2 then
          L1_2 = exports
          L1_2 = L1_2.ox_inventory
          L2_2 = L1_2
          L1_2 = L1_2.GetItemCount
          L3_2 = A0_2
          L1_2 = L1_2(L2_2, L3_2)
          L1_2 = L1_2 > 0
          return L1_2
        else
          L1_2 = L0_1.Functions
          L1_2 = L1_2.GetPlayerData
          L1_2 = L1_2()
          if L1_2 then
            L2_2 = L1_2.items
            if L2_2 then
              L2_2 = pairs
              L3_2 = L1_2.items
              L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
              for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
                L8_2 = L7_2.name
                if L8_2 == A0_2 then
                  L8_2 = L7_2.amount
                  if not L8_2 then
                    L8_2 = 0
                  end
                  if L8_2 > 0 then
                    L8_2 = true
                    return L8_2
                  end
                end
              end
            end
          end
          L2_2 = false
          return L2_2
        end
      end
    end
  end
  L1_2 = true
  return L1_2
end
HasRequiredItem = L7_1
function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if not A1_2 then
    A1_2 = 1
  end
  L2_2 = TriggerServerEvent
  L3_2 = "devkit_bodybag:serverRemoveItem"
  L4_2 = A0_2
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end
RemoveItem = L7_1
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L1_1
  if "esx" == L1_2 then
    L1_2 = L0_1.Game
    L1_2 = L1_2.GetClosestPlayer
    L1_2, L2_2 = L1_2()
    if -1 ~= L1_2 and A0_2 >= L2_2 then
      L3_2 = L1_2
      L4_2 = L2_2
      return L3_2, L4_2
    end
    L3_2 = nil
    L4_2 = nil
    return L3_2, L4_2
  else
    L1_2 = L1_1
    if "qbx" ~= L1_2 then
      L1_2 = L1_1
      if "qb" ~= L1_2 then
        goto lbl_53
      end
    end
    L1_2 = PlayerPedId
    L1_2 = L1_2()
    L2_2 = GetEntityCoords
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    L3_2 = L0_1.Functions
    L3_2 = L3_2.GetPlayersFromCoords
    L4_2 = L2_2
    L5_2 = A0_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = #L3_2
    if L4_2 > 0 then
      L4_2 = L3_2[1]
      L5_2 = GetPlayerPed
      L6_2 = L4_2
      L5_2 = L5_2(L6_2)
      L6_2 = GetEntityCoords
      L7_2 = L5_2
      L6_2 = L6_2(L7_2)
      L6_2 = L2_2 - L6_2
      L6_2 = #L6_2
      if A0_2 >= L6_2 then
        L7_2 = L4_2
        L8_2 = L6_2
        return L7_2, L8_2
      end
    end
    L4_2 = nil
    L5_2 = nil
    return L4_2, L5_2
  end
  ::lbl_53::
  L1_2 = nil
  L2_2 = nil
  return L1_2, L2_2
end
getClosestPlayerWithin = L7_1
function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = GetGameTimer
  L1_2 = L1_2()
  while true do
    L2_2 = NetworkDoesNetworkIdExist
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      break
    end
    L2_2 = GetGameTimer
    L2_2 = L2_2()
    L2_2 = L2_2 - L1_2
    L3_2 = 1000
    if not (L2_2 < L3_2) then
      break
    end
    L2_2 = Wait
    L3_2 = 0
    L2_2(L3_2)
  end
  L2_2 = NetworkDoesNetworkIdExist
  L3_2 = A0_2
  return L2_2(L3_2)
end
IsNetworkIdValid = L7_1
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = type
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if "number" == L2_2 then
    L2_2 = {}
    L3_2 = A0_2
    L2_2[1] = L3_2
    A0_2 = L2_2
  end
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = IsNetworkIdValid
    L9_2 = L7_2
    L8_2 = L8_2(L9_2)
    if L8_2 then
      L8_2 = table
      L8_2 = L8_2.insert
      L9_2 = L1_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
    end
  end
  return L1_2
end
RemoveInvalidNetworkIds = L7_1
L7_1 = CreateThread
function L8_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L0_2 = Config
  L0_2 = L0_2.CKCommand
  if L0_2 then
    L0_2 = Config
    L0_2 = L0_2.CKCommand
    if "" ~= L0_2 then
      L0_2 = TriggerEvent
      L1_2 = "chat:addSuggestion"
      L2_2 = "/"
      L3_2 = Config
      L3_2 = L3_2.CKCommand
      L2_2 = L2_2 .. L3_2
      L3_2 = "kill a player character permanently"
      L4_2 = {}
      L5_2 = {}
      L5_2.name = "id"
      L5_2.help = "The ID of the target player to CK"
      L4_2[1] = L5_2
      L0_2(L1_2, L2_2, L3_2, L4_2)
    end
  end
end
L7_1(L8_1)
