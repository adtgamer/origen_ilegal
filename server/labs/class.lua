local L0_1, L1_1, L2_1, L3_1
L0_1 = {}
L1_1 = 60000
L2_1 = Config
L2_1 = L2_1.Debug
if L2_1 then
  L1_1 = 5000
end
L2_1 = Citizen
L2_1 = L2_1.CreateThread
function L3_1()
  local L0_2, L1_2, L2_2
  L0_2 = MySQL
  L0_2 = L0_2.query
  L1_2 = "SELECT * FROM origen_ilegal_labs"
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = 1
    L2_3 = #A0_3
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = A0_3[L4_3]
      L6_3 = json
      L6_3 = L6_3.decode
      L7_3 = A0_3[L4_3]
      L7_3 = L7_3.ipl
      L6_3 = L6_3(L7_3)
      L5_3.ipl = L6_3
      L5_3 = A0_3[L4_3]
      L6_3 = json
      L6_3 = L6_3.decode
      L7_3 = A0_3[L4_3]
      L7_3 = L7_3.existences
      L6_3 = L6_3(L7_3)
      L5_3.existences = L6_3
      L5_3 = CreateLab
      L6_3 = A0_3[L4_3]
      L5_3(L6_3)
    end
  end
  L0_2(L1_2, L2_2)
end
L2_1(L3_1)
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.code
  if not L2_2 then
    L2_2 = false
    return L2_2
  end
  L3_2 = A0_2.code
  L2_2 = L0_1
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L3_2 = A0_2.code
    L2_2 = L0_1
    L2_2 = L2_2[L3_2]
    return L2_2
  end
  L2_2 = {}
  L3_2 = {}
  L2_2.Data = L3_2
  L3_2 = {}
  L2_2.Functions = L3_2
  L3_2 = {}
  L2_2.Players = L3_2
  L3_2 = L2_2.Data
  L4_2 = A0_2.code
  L3_2.code = L4_2
  L3_2 = L2_2.Data
  L4_2 = GetFreeDimension
  L4_2 = L4_2()
  L3_2.dimension = L4_2
  L3_2 = debugPrint
  L4_2 = "Creating lab "
  L5_2 = L2_2.Data
  L5_2 = L5_2.code
  L6_2 = " | Dimension: "
  L7_2 = L2_2.Data
  L7_2 = L7_2.dimension
  L4_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
  L3_2(L4_2)
  L3_2 = L2_2.Data
  L4_2 = A0_2.type
  if not L4_2 then
    L4_2 = "weed"
  end
  L3_2.type = L4_2
  if A1_2 then
    L3_2 = L2_2.Data
    L4_2 = Config
    L4_2 = L4_2.Labs
    L5_2 = L2_2.Data
    L5_2 = L5_2.type
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.DefaultIPL
    L3_2.ipl = L4_2
    L3_2 = L2_2.Data
    L4_2 = Config
    L4_2 = L4_2.Labs
    L5_2 = L2_2.Data
    L5_2 = L5_2.type
    L4_2 = L4_2[L5_2]
    L4_2 = L4_2.DefaultExistences
    L3_2.existences = L4_2
  else
    L3_2 = L2_2.Data
    L4_2 = A0_2.ipl
    if not L4_2 then
      L4_2 = Config
      L4_2 = L4_2.Labs
      L5_2 = A0_2.type
      L4_2 = L4_2[L5_2]
      L4_2 = L4_2.DefaultIPL
    end
    L3_2.ipl = L4_2
    L3_2 = A0_2.existences
    if L3_2 then
      L3_2 = Config
      L3_2 = L3_2.Labs
      L4_2 = A0_2.type
      L3_2 = L3_2[L4_2]
      if L3_2 then
        L3_2 = Config
        L3_2 = L3_2.Labs
        L4_2 = A0_2.type
        L3_2 = L3_2[L4_2]
        L3_2 = L3_2.DefaultExistences
        if L3_2 then
          L3_2 = L2_2.Data
          L4_2 = {}
          L3_2.existences = L4_2
          L3_2 = Config
          L3_2 = L3_2.Labs
          L4_2 = A0_2.type
          L3_2 = L3_2[L4_2]
          L3_2 = L3_2.DefaultExistences
          L4_2 = pairs
          L5_2 = L3_2
          L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
          for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
            L10_2 = L2_2.Data
            L10_2 = L10_2.existences
            L11_2 = {}
            L12_2 = A0_2.existences
            L12_2 = L12_2[L8_2]
            if L12_2 then
              L12_2 = A0_2.existences
              L12_2 = L12_2[L8_2]
              L12_2 = L12_2.amount
              if L12_2 then
                goto lbl_120
              end
            end
            L12_2 = L9_2.amount
            ::lbl_120::
            L11_2.amount = L12_2
            L12_2 = L9_2.max
            L11_2.max = L12_2
            L12_2 = L9_2.final
            L11_2.final = L12_2
            L10_2[L8_2] = L11_2
          end
      end
    end
    else
      L3_2 = L2_2.Data
      L4_2 = Config
      L4_2 = L4_2.Labs
      L5_2 = A0_2.type
      L4_2 = L4_2[L5_2]
      L4_2 = L4_2.DefaultExistences
      L3_2.existences = L4_2
    end
  end
  L3_2 = L2_2.Functions
  function L4_2(A0_3)
    local L1_3, L2_3
    L2_2.update = true
    L1_3 = Citizen
    L1_3 = L1_3.CreateThread
    function L2_3()
      local L0_4, L1_4, L2_4, L3_4
      L0_4 = L2_2.updating
      if L0_4 then
        L0_4 = L2_2.updating
        if L0_4 > 1 then
          L0_4 = A0_3
          if not L0_4 then
            return
        end
      end
      else
        L0_4 = L2_2.updating
        if L0_4 then
          L0_4 = L2_2.updating
          if 1 == L0_4 then
            L0_4 = A0_3
            if not L0_4 then
              L2_2.updating = 2
              while true do
                L0_4 = L2_2.updating
                if 2 ~= L0_4 then
                  break
                end
                L0_4 = Citizen
                L0_4 = L0_4.Wait
                L1_4 = 100
                L0_4(L1_4)
              end
          end
        end
        else
          L0_4 = A0_3
          if not L0_4 then
            L2_2.updating = 1
          end
        end
      end
      L0_4 = L2_2.Laptop
      if L0_4 then
        L0_4 = TriggerClientEvent
        L1_4 = "origen_ilegal:client:UpdateLabLaptop"
        L2_4 = L2_2.Laptop
        L3_4 = L2_2.Data
        L0_4(L1_4, L2_4, L3_4)
      end
      L0_4 = Citizen
      L0_4 = L0_4.Wait
      L1_4 = 1000
      L0_4(L1_4)
      L2_2.updating = 0
    end
    L1_3(L2_3)
  end
  L3_2.Update = L4_2
  L3_2 = L2_2.Functions
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = 1
    L1_3 = L2_2.Players
    L1_3 = #L1_3
    L2_3 = 1
    for L3_3 = L0_3, L1_3, L2_3 do
      L4_3 = L2_2.Functions
      L4_3 = L4_3.ExitPlayer
      L5_3 = L2_2.Players
      L5_3 = L5_3[L3_3]
      L4_3(L5_3)
    end
    L0_3 = MySQL
    L0_3 = L0_3.query
    L0_3 = L0_3.await
    L1_3 = "DELETE FROM origen_ilegal_labs WHERE code = ?"
    L2_3 = {}
    L3_3 = L2_2.Data
    L3_3 = L3_3.code
    L2_3[1] = L3_3
    L0_3(L1_3, L2_3)
    L0_3 = L2_2.Data
    L1_3 = L0_3.code
    L0_3 = L0_1
    L0_3[L1_3] = nil
    L0_3 = true
    return L0_3
  end
  L3_2.Delete = L4_2
  L3_2 = L2_2.Functions
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L1_3 = GetPlayerName
    L2_3 = A0_3
    L1_3 = L1_3(L2_3)
    L2_3 = debugPrint
    L3_3 = "Entering lab player "
    L4_3 = L1_3
    L5_3 = " | Dimension: "
    L6_3 = L2_2.Data
    L6_3 = L6_3.dimension
    L3_3 = L3_3 .. L4_3 .. L5_3 .. L6_3
    L2_3(L3_3)
    L2_3 = SetPlayerRoutingBucket
    L3_3 = A0_3
    L4_3 = L2_2.Data
    L4_3 = L4_3.dimension
    L2_3(L3_3, L4_3)
    L2_3 = table
    L2_3 = L2_3.insert
    L3_3 = L2_2.Players
    L4_3 = A0_3
    L2_3(L3_3, L4_3)
    L2_3 = L2_2.Players
    L2_3 = #L2_3
    return L2_3
  end
  L3_2.EnterPlayer = L4_2
  L3_2 = L2_2.Functions
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = 1
    L2_3 = L2_2.Players
    L2_3 = #L2_3
    L3_3 = 1
    for L4_3 = L1_3, L2_3, L3_3 do
      L5_3 = L2_2.Players
      L5_3 = L5_3[L4_3]
      if L5_3 == A0_3 then
        L5_3 = SetPlayerRoutingBucket
        L6_3 = A0_3
        L7_3 = 0
        L5_3(L6_3, L7_3)
        L5_3 = table
        L5_3 = L5_3.remove
        L6_3 = L2_2.Players
        L7_3 = L4_3
        L5_3(L6_3, L7_3)
        L5_3 = true
        return L5_3
      end
    end
    L1_3 = false
    return L1_3
  end
  L3_2.ExitPlayer = L4_2
  L3_2 = L2_2.Functions
  function L4_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3
    if A2_3 then
      L3_3 = L2_2.Data
      L3_3 = L3_3.existences
      L4_3 = {}
      L4_3.amount = A1_3
      L4_3.max = A1_3
      L4_3.final = true
      L3_3[A0_3] = L4_3
    end
    L3_3 = L2_2.Data
    L3_3 = L3_3.existences
    L3_3 = L3_3[A0_3]
    if not L3_3 then
      L3_3 = false
      return L3_3
    end
    L3_3 = L2_2.Data
    L3_3 = L3_3.existences
    L3_3 = L3_3[A0_3]
    L3_3 = L3_3.max
    L4_3 = L2_2.Data
    L4_3 = L4_3.existences
    L4_3 = L4_3[A0_3]
    L4_3 = L4_3.amount
    L4_3 = L4_3 + A1_3
    if L3_3 < L4_3 then
      L3_3 = false
      return L3_3
    end
    L3_3 = L2_2.Data
    L3_3 = L3_3.existences
    L3_3 = L3_3[A0_3]
    L4_3 = L2_2.Data
    L4_3 = L4_3.existences
    L4_3 = L4_3[A0_3]
    L4_3 = L4_3.amount
    L4_3 = L4_3 + A1_3
    L3_3.amount = L4_3
    L3_3 = L2_2.Functions
    L3_3 = L3_3.Update
    L3_3()
    L3_3 = L2_2.Data
    L3_3 = L3_3.existences
    L3_3 = L3_3[A0_3]
    return L3_3
  end
  L3_2.AddExistence = L4_2
  L3_2 = L2_2.Functions
  function L4_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3
    if A2_3 then
      L3_3 = L2_2.Data
      L3_3 = L3_3.existences
      L3_3[A0_3] = nil
      L3_3 = L2_2.Functions
      L3_3 = L3_3.Update
      L3_3()
      L3_3 = true
      return L3_3
    end
    L3_3 = L2_2.Data
    L3_3 = L3_3.existences
    L3_3 = L3_3[A0_3]
    if L3_3 then
      L3_3 = L2_2.Data
      L3_3 = L3_3.existences
      L3_3 = L3_3[A0_3]
      L3_3 = L3_3.amount
      if A1_3 <= L3_3 then
        L3_3 = L2_2.Data
        L3_3 = L3_3.existences
        L3_3 = L3_3[A0_3]
        L4_3 = L2_2.Data
        L4_3 = L4_3.existences
        L4_3 = L4_3[A0_3]
        L4_3 = L4_3.amount
        L4_3 = L4_3 - A1_3
        L3_3.amount = L4_3
        L3_3 = L2_2.Functions
        L3_3 = L3_3.Update
        L3_3()
        L3_3 = L2_2.Data
        L3_3 = L3_3.existences
        L3_3 = L3_3[A0_3]
        return L3_3
      end
    end
    L3_3 = false
    return L3_3
  end
  L3_2.RemoveExistence = L4_2
  L3_2 = L2_2.Functions
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = pairs
    L1_3 = L2_2.Data
    L1_3 = L1_3.existences
    L0_3, L1_3, L2_3, L3_3 = L0_3(L1_3)
    for L4_3, L5_3 in L0_3, L1_3, L2_3, L3_3 do
      L6_3 = L5_3.final
      if L6_3 then
        L6_3 = L4_3
        L7_3 = L5_3
        return L6_3, L7_3
      end
    end
    L0_3 = false
    return L0_3
  end
  L3_2.GetFinalItemName = L4_2
  L3_2 = L2_2.Functions
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = L2_2.Functions
    L1_3 = L1_3.GetFinalItemName
    L1_3, L2_3 = L1_3()
    if not L1_3 then
      L3_3 = {}
      L3_3.success = false
      L4_3 = Lang
      L5_3 = Config
      L5_3 = L5_3.Locales
      L4_3 = L4_3[L5_3]
      L4_3 = L4_3.notifications
      L4_3 = L4_3.no_final_item
      L3_3.message = L4_3
      return L3_3
    end
    L3_3 = L2_3.amount
    if A0_3 > L3_3 then
      L3_3 = {}
      L3_3.success = false
      L4_3 = Lang
      L5_3 = Config
      L5_3 = L5_3.Locales
      L4_3 = L4_3[L5_3]
      L4_3 = L4_3.notifications
      L4_3 = L4_3.not_enough_quantity
      L3_3.message = L4_3
      return L3_3
    end
    L3_3 = L2_2.Functions
    L3_3 = L3_3.RemoveExistence
    L4_3 = L1_3
    L5_3 = A0_3
    L6_3 = L2_2.Data
    L6_3 = L6_3.type
    L6_3 = "bunker" == L6_3
    L3_3(L4_3, L5_3, L6_3)
    L3_3 = L2_2.Functions
    L3_3 = L3_3.Update
    L3_3()
    L3_3 = {}
    L3_3.success = true
    L3_3.itemName = L1_3
    L3_3.amount = A0_3
    L4_3 = Lang
    L5_3 = Config
    L5_3 = L5_3.Locales
    L4_3 = L4_3[L5_3]
    L4_3 = L4_3.notifications
    L4_3 = L4_3.collected_item
    L5_3 = L4_3
    L4_3 = L4_3.format
    L6_3 = A0_3
    L7_3 = L1_3
    L4_3 = L4_3(L5_3, L6_3, L7_3)
    L3_3.message = L4_3
    return L3_3
  end
  L3_2.CollectFinalItem = L4_2
  L3_2 = L2_2.Functions
  function L4_2(A0_3, A1_3)
    local L2_3
    L2_3 = L2_2.Data
    L2_3 = L2_3.existences
    L2_3 = L2_3[A0_3]
    if L2_3 then
      L2_3 = L2_2.Data
      L2_3 = L2_3.existences
      L2_3 = L2_3[A0_3]
      L2_3.amount = A1_3
      L2_3 = L2_2.Functions
      L2_3 = L2_3.Update
      L2_3()
      L2_3 = L2_2.Data
      L2_3 = L2_3.existences
      L2_3 = L2_3[A0_3]
      return L2_3
    end
    L2_3 = false
    return L2_3
  end
  L3_2.SetExistence = L4_2
  L3_2 = L2_2.Functions
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = MySQL
    L0_3 = L0_3.update
    L1_3 = "UPDATE origen_ilegal_labs SET ipl = ?, existences = ? WHERE code = ?"
    L2_3 = {}
    L3_3 = json
    L3_3 = L3_3.encode
    L4_3 = L2_2.Data
    L4_3 = L4_3.ipl
    L3_3 = L3_3(L4_3)
    L4_3 = json
    L4_3 = L4_3.encode
    L5_3 = L2_2.Data
    L5_3 = L5_3.existences
    L4_3 = L4_3(L5_3)
    L5_3 = L2_2.Data
    L5_3 = L5_3.code
    L2_3[1] = L3_3
    L2_3[2] = L4_3
    L2_3[3] = L5_3
    function L3_3(A0_4)
      local L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4
      if 0 == A0_4 then
        L1_4 = MySQL
        L1_4 = L1_4.insert
        L2_4 = "INSERT INTO origen_ilegal_labs (code, type, ipl, existences) VALUES (?, ?, ?, ?)"
        L3_4 = {}
        L4_4 = L2_2.Data
        L4_4 = L4_4.code
        L5_4 = L2_2.Data
        L5_4 = L5_4.type
        L6_4 = json
        L6_4 = L6_4.encode
        L7_4 = L2_2.Data
        L7_4 = L7_4.ipl
        L6_4 = L6_4(L7_4)
        L7_4 = json
        L7_4 = L7_4.encode
        L8_4 = L2_2.Data
        L8_4 = L8_4.existences
        L7_4, L8_4 = L7_4(L8_4)
        L3_4[1] = L4_4
        L3_4[2] = L5_4
        L3_4[3] = L6_4
        L3_4[4] = L7_4
        L3_4[5] = L8_4
        L1_4(L2_4, L3_4)
      end
    end
    L0_3(L1_3, L2_3, L3_3)
    L2_2.update = false
  end
  L3_2.Save = L4_2
  L3_2 = L2_2.Data
  L4_2 = L3_2.code
  L3_2 = L0_1
  L3_2[L4_2] = L2_2
  return L2_2
end
CreateLab = L2_1
function L2_1(A0_2)
  local L1_2
  L1_2 = L0_1
  L1_2 = L1_2[A0_2]
  return L1_2
end
GetLab = L2_1
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = pairs
  L2_2 = L0_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = 1
    L8_2 = L6_2.Players
    L8_2 = #L8_2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = L6_2.Players
      L11_2 = L11_2[L10_2]
      if L11_2 == A0_2 then
        return L6_2
      end
    end
  end
  L1_2 = false
  return L1_2
end
GetLabByPlayer = L2_1
L2_1 = {}
dims = L2_1
function L2_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = math
  L0_2 = L0_2.random
  L1_2 = 300
  L2_2 = 5000
  L0_2 = L0_2(L1_2, L2_2)
  while true do
    L1_2 = dims
    L1_2 = L1_2[L0_2]
    if not L1_2 then
      break
    end
    L1_2 = math
    L1_2 = L1_2.random
    L2_2 = 300
    L3_2 = 5000
    L1_2 = L1_2(L2_2, L3_2)
    L0_2 = L1_2
    L1_2 = Wait
    L2_2 = 1
    L1_2(L2_2)
  end
  L1_2 = dims
  L1_2[L0_2] = true
  return L0_2
end
GetFreeDimension = L2_1
L2_1 = Citizen
L2_1 = L2_1.CreateThread
function L3_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  while true do
    L0_2 = os
    L0_2 = L0_2.time
    L0_2 = L0_2()
    L1_2 = os
    L1_2 = L1_2.nanotime
    L1_2 = L1_2()
    L2_2 = pairs
    L3_2 = L0_1
    L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
    for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
      L8_2 = L7_2.Data
      L8_2 = L8_2.type
      if "weed" == L8_2 then
        L8_2 = false
        L9_2 = L7_2.Data
        L9_2 = L9_2.ipl
        L9_2 = L9_2.plants
        if L9_2 then
          L9_2 = 1
          L10_2 = L7_2.Data
          L10_2 = L10_2.ipl
          L10_2 = L10_2.plants
          L10_2 = #L10_2
          L11_2 = 1
          for L12_2 = L9_2, L10_2, L11_2 do
            L13_2 = L7_2.Data
            L13_2 = L13_2.ipl
            L13_2 = L13_2.plants
            L13_2 = L13_2[L12_2]
            L13_2 = L13_2.time
            if L13_2 then
              L13_2 = L7_2.Data
              L13_2 = L13_2.ipl
              L13_2 = L13_2.plants
              L13_2 = L13_2[L12_2]
              L13_2 = L13_2.stage
              if "cutted" ~= L13_2 then
                L13_2 = L7_2.Data
                L13_2 = L13_2.ipl
                L13_2 = L13_2.plants
                L13_2 = L13_2[L12_2]
                L13_2 = L13_2.time
                L13_2 = L0_2 - L13_2
                L14_2 = Config
                L14_2 = L14_2.Labs
                L14_2 = L14_2.weed
                L14_2 = L14_2.Plants_time
                L15_2 = L7_2.Data
                L15_2 = L15_2.ipl
                L15_2 = L15_2.plants
                L15_2 = L15_2[L12_2]
                L15_2 = L15_2.stage
                L14_2 = L14_2[L15_2]
                if L13_2 >= L14_2 then
                  L13_2 = L7_2.Data
                  L13_2 = L13_2.ipl
                  L13_2 = L13_2.plants
                  L13_2 = L13_2[L12_2]
                  L13_2 = L13_2.stage
                  if "small" == L13_2 then
                    L13_2 = L7_2.Data
                    L13_2 = L13_2.ipl
                    L13_2 = L13_2.plants
                    L13_2 = L13_2[L12_2]
                    L13_2.stage = "medium"
                    L13_2 = L7_2.Data
                    L13_2 = L13_2.ipl
                    L13_2 = L13_2.plants
                    L13_2 = L13_2[L12_2]
                    L13_2.uncollectable = nil
                    L13_2 = L7_2.Data
                    L13_2 = L13_2.ipl
                    L13_2 = L13_2.plants
                    L13_2 = L13_2[L12_2]
                    L13_2.time = L0_2
                    L8_2 = true
                  else
                    L13_2 = L7_2.Data
                    L13_2 = L13_2.ipl
                    L13_2 = L13_2.plants
                    L13_2 = L13_2[L12_2]
                    L13_2 = L13_2.stage
                    if "medium" == L13_2 then
                      L13_2 = L7_2.Data
                      L13_2 = L13_2.ipl
                      L13_2 = L13_2.plants
                      L13_2 = L13_2[L12_2]
                      L13_2.stage = "full"
                      L13_2 = L7_2.Data
                      L13_2 = L13_2.ipl
                      L13_2 = L13_2.plants
                      L13_2 = L13_2[L12_2]
                      L13_2.uncollectable = nil
                      L13_2 = L7_2.Data
                      L13_2 = L13_2.ipl
                      L13_2 = L13_2.plants
                      L13_2 = L13_2[L12_2]
                      L13_2.time = L0_2
                      L8_2 = true
                    else
                      L13_2 = L7_2.Data
                      L13_2 = L13_2.ipl
                      L13_2 = L13_2.plants
                      L13_2 = L13_2[L12_2]
                      L13_2 = L13_2.stage
                      if "full" == L13_2 then
                        L13_2 = Config
                        L13_2 = L13_2.EnableWeedDestruction
                        if L13_2 then
                          L13_2 = L7_2.Data
                          L13_2 = L13_2.ipl
                          L13_2 = L13_2.plants
                          L13_2 = L13_2[L12_2]
                          L13_2.stage = "cutted"
                          L13_2 = L7_2.Data
                          L13_2 = L13_2.ipl
                          L13_2 = L13_2.plants
                          L13_2 = L13_2[L12_2]
                          L13_2.uncollectable = nil
                          L8_2 = true
                        end
                      end
                    end
                  end
                else
                  L13_2 = L7_2.Data
                  L13_2 = L13_2.ipl
                  L13_2 = L13_2.plants
                  L13_2 = L13_2[L12_2]
                  L13_2 = L13_2.uncollectable
                  if L13_2 then
                    L13_2 = L7_2.Data
                    L13_2 = L13_2.ipl
                    L13_2 = L13_2.plants
                    L13_2 = L13_2[L12_2]
                    L13_2 = L13_2.time
                    L13_2 = L0_2 - L13_2
                    L14_2 = Config
                    L14_2 = L14_2.Labs
                    L14_2 = L14_2.weed
                    L14_2 = L14_2.Plants_time
                    L15_2 = L7_2.Data
                    L15_2 = L15_2.ipl
                    L15_2 = L15_2.plants
                    L15_2 = L15_2[L12_2]
                    L15_2 = L15_2.stage
                    L14_2 = L14_2[L15_2]
                    L14_2 = L14_2 / 2
                    if L13_2 >= L14_2 then
                      L13_2 = L7_2.Data
                      L13_2 = L13_2.ipl
                      L13_2 = L13_2.plants
                      L13_2 = L13_2[L12_2]
                      L13_2.uncollectable = nil
                    end
                  end
                end
              end
            else
              L13_2 = L7_2.Data
              L13_2 = L13_2.ipl
              L13_2 = L13_2.plants
              L13_2 = L13_2[L12_2]
              L13_2.time = L0_2
              L8_2 = true
            end
          end
        end
        L9_2 = L7_2.Data
        L9_2 = L9_2.ipl
        L9_2 = L9_2.dry
        if L9_2 then
          L9_2 = tonumber
          L10_2 = L7_2.Data
          L10_2 = L10_2.ipl
          L10_2 = L10_2.dry
          L9_2 = L9_2(L10_2)
          if L9_2 then
            L9_2 = L7_2.Data
            L9_2 = L9_2.ipl
            L9_2 = L9_2.dry
            L9_2 = L0_2 - L9_2
            L10_2 = Config
            L10_2 = L10_2.Labs
            L10_2 = L10_2.weed
            L10_2 = L10_2.Cooldowns
            L10_2 = L10_2.dry
            if L9_2 >= L10_2 then
              L9_2 = L7_2.Data
              L9_2 = L9_2.ipl
              L9_2.dry = true
              L9_2 = L7_2.Data
              L9_2 = L9_2.existences
              L9_2 = L9_2.cutted
              if L9_2 then
                L9_2 = L7_2.Functions
                L9_2 = L9_2.AddExistence
                L10_2 = "dryed"
                L11_2 = L7_2.Data
                L11_2 = L11_2.existences
                L11_2 = L11_2.cutted
                L11_2 = L11_2.amount
                L9_2 = L9_2(L10_2, L11_2)
                if L9_2 then
                  L9_2 = L7_2.Functions
                  L9_2 = L9_2.RemoveExistence
                  L10_2 = "cutted"
                  L11_2 = L7_2.Data
                  L11_2 = L11_2.existences
                  L11_2 = L11_2.cutted
                  L11_2 = L11_2.amount
                  L9_2(L10_2, L11_2)
                end
              end
              if not L8_2 then
                L9_2 = L7_2.Functions
                L9_2 = L9_2.Update
                L9_2()
              end
            end
          end
        end
        L9_2 = L7_2.Data
        L9_2 = L9_2.ipl
        L9_2 = L9_2.package
        if L9_2 then
          L9_2 = L7_2.Data
          L9_2 = L9_2.ipl
          L9_2 = L9_2.package
          L9_2 = L0_2 - L9_2
          L10_2 = Config
          L10_2 = L10_2.Labs
          L10_2 = L10_2.weed
          L10_2 = L10_2.Cooldowns
          L10_2 = L10_2.package
          if L9_2 >= L10_2 then
            L9_2 = L7_2.Data
            L9_2 = L9_2.ipl
            L9_2.package = nil
            L9_2 = L7_2.Data
            L9_2 = L9_2.existences
            L9_2 = L9_2.dryed
            if L9_2 then
              L9_2 = L7_2.Functions
              L9_2 = L9_2.AddExistence
              L10_2 = "packaged_weed"
              L11_2 = L7_2.Data
              L11_2 = L11_2.existences
              L11_2 = L11_2.dryed
              L11_2 = L11_2.amount
              L9_2 = L9_2(L10_2, L11_2)
              if L9_2 then
                L9_2 = L7_2.Functions
                L9_2 = L9_2.RemoveExistence
                L10_2 = "dryed"
                L11_2 = L7_2.Data
                L11_2 = L11_2.existences
                L11_2 = L11_2.dryed
                L11_2 = L11_2.amount
                L9_2(L10_2, L11_2)
              end
            end
            if not L8_2 then
              L9_2 = L7_2.Functions
              L9_2 = L9_2.Update
              L9_2()
            end
          end
        end
        if L8_2 then
          L9_2 = L7_2.Functions
          L9_2 = L9_2.Update
          L9_2()
          L9_2 = 1
          L10_2 = L7_2.Players
          L10_2 = #L10_2
          L11_2 = 1
          for L12_2 = L9_2, L10_2, L11_2 do
            L13_2 = TriggerClientEvent
            L14_2 = "origen_ilegal:client:UpdateLabIPL"
            L15_2 = L7_2.Players
            L15_2 = L15_2[L12_2]
            L16_2 = "WeedPlants"
            L17_2 = L7_2.Data
            L17_2 = L17_2.ipl
            L17_2 = L17_2.plants
            L18_2 = "weed"
            L19_2 = L7_2.Data
            L19_2 = L19_2.code
            L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
          end
        end
      else
        L8_2 = L7_2.Data
        L8_2 = L8_2.type
        if "meth" == L8_2 then
          L8_2 = L7_2.Data
          L8_2 = L8_2.ipl
          L8_2 = L8_2.workers
          if L8_2 then
            L8_2 = 1
            L9_2 = L7_2.Data
            L9_2 = L9_2.ipl
            L9_2 = L9_2.workers
            L9_2 = #L9_2
            L10_2 = 1
            for L11_2 = L8_2, L9_2, L10_2 do
              L12_2 = L7_2.Data
              L12_2 = L12_2.ipl
              L12_2 = L12_2.workers
              L12_2 = L12_2[L11_2]
              L12_2 = L12_2.time
              if L12_2 then
                L12_2 = L7_2.Data
                L12_2 = L12_2.ipl
                L12_2 = L12_2.workers
                L12_2 = L12_2[L11_2]
                L12_2 = L12_2.stage
                if "collected" ~= L12_2 then
                  L12_2 = L7_2.Data
                  L12_2 = L12_2.ipl
                  L12_2 = L12_2.workers
                  L12_2 = L12_2[L11_2]
                  L12_2 = L12_2.time
                  L12_2 = L0_2 - L12_2
                  L13_2 = Config
                  L13_2 = L13_2.Labs
                  L13_2 = L13_2.meth
                  L13_2 = L13_2.Workers_time
                  L14_2 = L7_2.Data
                  L14_2 = L14_2.ipl
                  L14_2 = L14_2.workers
                  L14_2 = L14_2[L11_2]
                  L14_2 = L14_2.stage
                  L13_2 = L13_2[L14_2]
                  if L12_2 >= L13_2 then
                    L12_2 = L7_2.Data
                    L12_2 = L12_2.ipl
                    L12_2 = L12_2.workers
                    L12_2 = L12_2[L11_2]
                    L12_2 = L12_2.stage
                    if "working" == L12_2 then
                      L12_2 = L7_2.Data
                      L12_2 = L12_2.ipl
                      L12_2 = L12_2.workers
                      L12_2 = L12_2[L11_2]
                      L12_2.stage = "collectable"
                      L12_2 = L7_2.Data
                      L12_2 = L12_2.ipl
                      L12_2 = L12_2.workers
                      L12_2 = L12_2[L11_2]
                      L12_2.uncollectable = nil
                      L12_2 = L7_2.Data
                      L12_2 = L12_2.ipl
                      L12_2 = L12_2.workers
                      L12_2 = L12_2[L11_2]
                      L12_2.time = L0_2
                      anythingchanged = true
                    end
                  end
                end
              else
                L12_2 = L7_2.Data
                L12_2 = L12_2.ipl
                L12_2 = L12_2.workers
                L12_2 = L12_2[L11_2]
                L12_2.time = L0_2
                anythingchanged = true
              end
            end
          end
          L8_2 = L7_2.Data
          L8_2 = L8_2.ipl
          L8_2 = L8_2.cooking
          if L8_2 then
            L8_2 = L7_2.Data
            L8_2 = L8_2.ipl
            L8_2 = L8_2.cooking
            L8_2 = L0_2 - L8_2
            L9_2 = Config
            L9_2 = L9_2.Labs
            L9_2 = L9_2.meth
            L9_2 = L9_2.Cooldowns
            L9_2 = L9_2.cook
            if L8_2 >= L9_2 then
              L8_2 = L7_2.Data
              L8_2 = L8_2.ipl
              L8_2.cooking = nil
              L8_2 = L7_2.Data
              L8_2 = L8_2.existences
              L8_2 = L8_2.chemicals
              if L8_2 then
                L8_2 = L7_2.Functions
                L8_2 = L8_2.AddExistence
                L9_2 = "meth"
                L10_2 = L7_2.Data
                L10_2 = L10_2.existences
                L10_2 = L10_2.chemicals
                L10_2 = L10_2.amount
                L8_2 = L8_2(L9_2, L10_2)
                if L8_2 then
                  L8_2 = L7_2.Functions
                  L8_2 = L8_2.RemoveExistence
                  L9_2 = "chemicals"
                  L10_2 = L7_2.Data
                  L10_2 = L10_2.existences
                  L10_2 = L10_2.chemicals
                  L10_2 = L10_2.amount
                  L8_2(L9_2, L10_2)
                end
              end
              L8_2 = anythingchanged
              if not L8_2 then
                L8_2 = L7_2.Functions
                L8_2 = L8_2.Update
                L8_2()
              end
            end
          end
          L8_2 = L7_2.Data
          L8_2 = L8_2.ipl
          L8_2 = L8_2.package
          if L8_2 then
            L8_2 = L7_2.Data
            L8_2 = L8_2.ipl
            L8_2 = L8_2.package
            L8_2 = L0_2 - L8_2
            L9_2 = Config
            L9_2 = L9_2.Labs
            L9_2 = L9_2.meth
            L9_2 = L9_2.Cooldowns
            L9_2 = L9_2.package
            if L8_2 >= L9_2 then
              L8_2 = L7_2.Data
              L8_2 = L8_2.ipl
              L8_2.package = nil
              L8_2 = L7_2.Data
              L8_2 = L8_2.existences
              L8_2 = L8_2.meth
              if L8_2 then
                L8_2 = L7_2.Functions
                L8_2 = L8_2.AddExistence
                L9_2 = "meth_bag"
                L10_2 = L7_2.Data
                L10_2 = L10_2.existences
                L10_2 = L10_2.meth
                L10_2 = L10_2.amount
                L8_2 = L8_2(L9_2, L10_2)
                if L8_2 then
                  L8_2 = L7_2.Functions
                  L8_2 = L8_2.RemoveExistence
                  L9_2 = "meth"
                  L10_2 = L7_2.Data
                  L10_2 = L10_2.existences
                  L10_2 = L10_2.meth
                  L10_2 = L10_2.amount
                  L8_2(L9_2, L10_2)
                end
              end
              L8_2 = anythingchanged
              if not L8_2 then
                L8_2 = L7_2.Functions
                L8_2 = L8_2.Update
                L8_2()
              end
            end
          end
          L8_2 = anythingchanged
          if L8_2 then
            L8_2 = L7_2.Functions
            L8_2 = L8_2.Update
            L8_2()
            L8_2 = 1
            L9_2 = L7_2.Players
            L9_2 = #L9_2
            L10_2 = 1
            for L11_2 = L8_2, L9_2, L10_2 do
              L12_2 = TriggerClientEvent
              L13_2 = "origen_ilegal:client:UpdateLabIPL"
              L14_2 = L7_2.Players
              L14_2 = L14_2[L11_2]
              L15_2 = "MethWorkers"
              L16_2 = L7_2.Data
              L16_2 = L16_2.ipl
              L16_2 = L16_2.workers
              L17_2 = "meth"
              L18_2 = L7_2.Data
              L18_2 = L18_2.code
              L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
            end
          end
        else
          L8_2 = L7_2.Data
          L8_2 = L8_2.type
          if "coke" == L8_2 then
            L8_2 = L7_2.Data
            L8_2 = L8_2.ipl
            L8_2 = L8_2.workers
            if L8_2 then
              L8_2 = 1
              L9_2 = L7_2.Data
              L9_2 = L9_2.ipl
              L9_2 = L9_2.workers
              L9_2 = #L9_2
              L10_2 = 1
              for L11_2 = L8_2, L9_2, L10_2 do
                L12_2 = L7_2.Data
                L12_2 = L12_2.ipl
                L12_2 = L12_2.workers
                L12_2 = L12_2[L11_2]
                L12_2 = L12_2.time
                if L12_2 then
                  L12_2 = L7_2.Data
                  L12_2 = L12_2.ipl
                  L12_2 = L12_2.workers
                  L12_2 = L12_2[L11_2]
                  L12_2 = L12_2.stage
                  if "collected" ~= L12_2 then
                    L12_2 = L7_2.Data
                    L12_2 = L12_2.ipl
                    L12_2 = L12_2.workers
                    L12_2 = L12_2[L11_2]
                    L12_2 = L12_2.time
                    L12_2 = L0_2 - L12_2
                    L13_2 = Config
                    L13_2 = L13_2.Labs
                    L13_2 = L13_2.coke
                    L13_2 = L13_2.Workers_time
                    L14_2 = L7_2.Data
                    L14_2 = L14_2.ipl
                    L14_2 = L14_2.workers
                    L14_2 = L14_2[L11_2]
                    L14_2 = L14_2.stage
                    L13_2 = L13_2[L14_2]
                    if L12_2 >= L13_2 then
                      L12_2 = L7_2.Data
                      L12_2 = L12_2.ipl
                      L12_2 = L12_2.workers
                      L12_2 = L12_2[L11_2]
                      L12_2 = L12_2.stage
                      if "working" == L12_2 then
                        L12_2 = L7_2.Data
                        L12_2 = L12_2.ipl
                        L12_2 = L12_2.workers
                        L12_2 = L12_2[L11_2]
                        L12_2.stage = "collectable"
                        L12_2 = L7_2.Data
                        L12_2 = L12_2.ipl
                        L12_2 = L12_2.workers
                        L12_2 = L12_2[L11_2]
                        L12_2.uncollectable = nil
                        L12_2 = L7_2.Data
                        L12_2 = L12_2.ipl
                        L12_2 = L12_2.workers
                        L12_2 = L12_2[L11_2]
                        L12_2.time = L0_2
                        anythingchanged = true
                      end
                    end
                  end
                else
                  L12_2 = L7_2.Data
                  L12_2 = L12_2.ipl
                  L12_2 = L12_2.workers
                  L12_2 = L12_2[L11_2]
                  L12_2.time = L0_2
                  anythingchanged = true
                end
              end
            end
            L8_2 = L7_2.Data
            L8_2 = L8_2.ipl
            L8_2 = L8_2.cooking
            if L8_2 then
              L8_2 = L7_2.Data
              L8_2 = L8_2.ipl
              L8_2 = L8_2.cooking
              L8_2 = L0_2 - L8_2
              L9_2 = Config
              L9_2 = L9_2.Labs
              L9_2 = L9_2.coke
              L9_2 = L9_2.Cooldowns
              L9_2 = L9_2.cook
              if L8_2 >= L9_2 then
                L8_2 = L7_2.Data
                L8_2 = L8_2.ipl
                L8_2.cooking = nil
                L8_2 = L7_2.Data
                L8_2 = L8_2.existences
                L8_2 = L8_2.cocaine_uncut
                if L8_2 then
                  L8_2 = L7_2.Functions
                  L8_2 = L8_2.AddExistence
                  L9_2 = "cocaine"
                  L10_2 = L7_2.Data
                  L10_2 = L10_2.existences
                  L10_2 = L10_2.cocaine_uncut
                  L10_2 = L10_2.amount
                  L8_2 = L8_2(L9_2, L10_2)
                  if L8_2 then
                    L8_2 = L7_2.Functions
                    L8_2 = L8_2.RemoveExistence
                    L9_2 = "cocaine_uncut"
                    L10_2 = L7_2.Data
                    L10_2 = L10_2.existences
                    L10_2 = L10_2.cocaine_uncut
                    L10_2 = L10_2.amount
                    L8_2(L9_2, L10_2)
                  end
                end
                L8_2 = anythingchanged
                if not L8_2 then
                  L8_2 = L7_2.Functions
                  L8_2 = L8_2.Update
                  L8_2()
                end
              end
            end
            L8_2 = L7_2.Data
            L8_2 = L8_2.ipl
            L8_2 = L8_2.package
            if L8_2 then
              L8_2 = L7_2.Data
              L8_2 = L8_2.ipl
              L8_2 = L8_2.package
              L8_2 = L0_2 - L8_2
              L9_2 = Config
              L9_2 = L9_2.Labs
              L9_2 = L9_2.coke
              L9_2 = L9_2.Cooldowns
              L9_2 = L9_2.package
              if L8_2 >= L9_2 then
                L8_2 = L7_2.Data
                L8_2 = L8_2.ipl
                L8_2.package = nil
                L8_2 = L7_2.Data
                L8_2 = L8_2.existences
                L8_2 = L8_2.cocaine
                if L8_2 then
                  L8_2 = L7_2.Functions
                  L8_2 = L8_2.AddExistence
                  L9_2 = "cocaine_bag"
                  L10_2 = L7_2.Data
                  L10_2 = L10_2.existences
                  L10_2 = L10_2.cocaine
                  L10_2 = L10_2.amount
                  L8_2 = L8_2(L9_2, L10_2)
                  if L8_2 then
                    L8_2 = L7_2.Functions
                    L8_2 = L8_2.RemoveExistence
                    L9_2 = "cocaine"
                    L10_2 = L7_2.Data
                    L10_2 = L10_2.existences
                    L10_2 = L10_2.cocaine
                    L10_2 = L10_2.amount
                    L8_2(L9_2, L10_2)
                  end
                end
                L8_2 = anythingchanged
                if not L8_2 then
                  L8_2 = L7_2.Functions
                  L8_2 = L8_2.Update
                  L8_2()
                end
              end
            end
            L8_2 = anythingchanged
            if L8_2 then
              L8_2 = L7_2.Functions
              L8_2 = L8_2.Update
              L8_2()
              L8_2 = 1
              L9_2 = L7_2.Players
              L9_2 = #L9_2
              L10_2 = 1
              for L11_2 = L8_2, L9_2, L10_2 do
                L12_2 = TriggerClientEvent
                L13_2 = "origen_ilegal:client:UpdateLabIPL"
                L14_2 = L7_2.Players
                L14_2 = L14_2[L11_2]
                L15_2 = "CokeWorkers"
                L16_2 = L7_2.Data
                L16_2 = L16_2.ipl
                L16_2 = L16_2.workers
                L17_2 = "coke"
                L18_2 = L7_2.Data
                L18_2 = L18_2.code
                L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
              end
            end
          else
            L8_2 = L7_2.Data
            L8_2 = L8_2.type
            if "bunker" == L8_2 then
              L8_2 = L7_2.Data
              L8_2 = L8_2.ipl
              L8_2 = L8_2.workers
              if L8_2 then
                L8_2 = 1
                L9_2 = L7_2.Data
                L9_2 = L9_2.ipl
                L9_2 = L9_2.workers
                L9_2 = #L9_2
                L10_2 = 1
                for L11_2 = L8_2, L9_2, L10_2 do
                  L12_2 = L7_2.Data
                  L12_2 = L12_2.ipl
                  L12_2 = L12_2.workers
                  L12_2 = L12_2[L11_2]
                  L12_2 = L12_2.time
                  if L12_2 then
                    L12_2 = L7_2.Data
                    L12_2 = L12_2.ipl
                    L12_2 = L12_2.workers
                    L12_2 = L12_2[L11_2]
                    L12_2 = L12_2.stage
                    if "collected" ~= L12_2 then
                      L12_2 = L7_2.Data
                      L12_2 = L12_2.ipl
                      L12_2 = L12_2.workers
                      L12_2 = L12_2[L11_2]
                      L12_2 = L12_2.time
                      L12_2 = L0_2 - L12_2
                      L13_2 = Config
                      L13_2 = L13_2.Labs
                      L13_2 = L13_2.bunker
                      L13_2 = L13_2.Workers_time
                      L14_2 = L7_2.Data
                      L14_2 = L14_2.ipl
                      L14_2 = L14_2.workers
                      L14_2 = L14_2[L11_2]
                      L14_2 = L14_2.stage
                      L13_2 = L13_2[L14_2]
                      if L12_2 >= L13_2 then
                        L12_2 = L7_2.Data
                        L12_2 = L12_2.ipl
                        L12_2 = L12_2.workers
                        L12_2 = L12_2[L11_2]
                        L12_2 = L12_2.stage
                        if "working" == L12_2 then
                          L12_2 = L7_2.Data
                          L12_2 = L12_2.ipl
                          L12_2 = L12_2.workers
                          L12_2 = L12_2[L11_2]
                          L12_2.stage = "collectable"
                          L12_2 = L7_2.Data
                          L12_2 = L12_2.ipl
                          L12_2 = L12_2.workers
                          L12_2 = L12_2[L11_2]
                          L12_2.uncollectable = nil
                          L12_2 = L7_2.Data
                          L12_2 = L12_2.ipl
                          L12_2 = L12_2.workers
                          L12_2 = L12_2[L11_2]
                          L12_2.time = L0_2
                          anythingchanged = true
                        end
                      end
                    end
                  else
                    L12_2 = L7_2.Data
                    L12_2 = L12_2.ipl
                    L12_2 = L12_2.workers
                    L12_2 = L12_2[L11_2]
                    L12_2.time = L0_2
                    anythingchanged = true
                  end
                end
              end
              L8_2 = L7_2.Data
              L8_2 = L8_2.ipl
              L8_2 = L8_2.building
              if L8_2 then
                L8_2 = L7_2.Data
                L8_2 = L8_2.ipl
                L8_2 = L8_2.building
                L8_2 = L0_2 - L8_2
                L9_2 = Config
                L9_2 = L9_2.Labs
                L9_2 = L9_2.bunker
                L9_2 = L9_2.Cooldowns
                L9_2 = L9_2.build
                if L8_2 >= L9_2 then
                  L8_2 = L7_2.Data
                  L8_2 = L8_2.ipl
                  L8_2.building = nil
                  L8_2 = L7_2.Data
                  L8_2 = L8_2.existences
                  L8_2 = L8_2.materials
                  if L8_2 then
                    L8_2 = L7_2.Functions
                    L8_2 = L8_2.AddExistence
                    L9_2 = "parts"
                    L10_2 = L7_2.Data
                    L10_2 = L10_2.existences
                    L10_2 = L10_2.materials
                    L10_2 = L10_2.amount
                    L8_2 = L8_2(L9_2, L10_2)
                    if L8_2 then
                      L8_2 = L7_2.Functions
                      L8_2 = L8_2.RemoveExistence
                      L9_2 = "materials"
                      L10_2 = L7_2.Data
                      L10_2 = L10_2.existences
                      L10_2 = L10_2.materials
                      L10_2 = L10_2.amount
                      L8_2(L9_2, L10_2)
                    end
                  end
                  L8_2 = anythingchanged
                  if not L8_2 then
                    L8_2 = L7_2.Functions
                    L8_2 = L8_2.Update
                    L8_2()
                  end
                end
              end
              L8_2 = L7_2.Data
              L8_2 = L8_2.ipl
              L8_2 = L8_2.mounting
              if L8_2 then
                L8_2 = L7_2.Data
                L8_2 = L8_2.ipl
                L8_2 = L8_2.mounting
                L8_2 = L8_2.time
                L8_2 = L0_2 - L8_2
                L9_2 = L7_2.Data
                L9_2 = L9_2.ipl
                L9_2 = L9_2.mounting
                L9_2 = L9_2.needtime
                if L8_2 >= L9_2 then
                  L8_2 = L7_2.Functions
                  L8_2 = L8_2.AddExistence
                  L9_2 = L7_2.Data
                  L9_2 = L9_2.ipl
                  L9_2 = L9_2.mounting
                  L9_2 = L9_2.weapon
                  L10_2 = 1
                  L11_2 = true
                  L8_2(L9_2, L10_2, L11_2)
                  L8_2 = L7_2.Data
                  L8_2 = L8_2.ipl
                  L8_2.mounting = nil
                  L8_2 = anythingchanged
                  if not L8_2 then
                    L8_2 = L7_2.Functions
                    L8_2 = L8_2.Update
                    L8_2()
                  end
                end
              end
              L8_2 = anythingchanged
              if L8_2 then
                L8_2 = L7_2.Functions
                L8_2 = L8_2.Update
                L8_2()
                L8_2 = 1
                L9_2 = L7_2.Players
                L9_2 = #L9_2
                L10_2 = 1
                for L11_2 = L8_2, L9_2, L10_2 do
                  L12_2 = TriggerClientEvent
                  L13_2 = "origen_ilegal:client:UpdateLabIPL"
                  L14_2 = L7_2.Players
                  L14_2 = L14_2[L11_2]
                  L15_2 = "BunkerWorkers"
                  L16_2 = L7_2.Data
                  L16_2 = L16_2.ipl
                  L16_2 = L16_2.workers
                  L17_2 = "bunker"
                  L18_2 = L7_2.Data
                  L18_2 = L18_2.code
                  L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
                end
              end
            end
          end
        end
      end
      L8_2 = L7_2.update
      if L8_2 then
        L8_2 = L7_2.Functions
        L8_2 = L8_2.Save
        L8_2()
        L8_2 = Citizen
        L8_2 = L8_2.Wait
        L9_2 = 1000
        L8_2(L9_2)
      end
    end
    L2_2 = os
    L2_2 = L2_2.nanotime
    L2_2 = L2_2()
    L3_2 = L2_2 - L1_2
    L3_2 = L3_2 / 1000000
    L4_2 = Citizen
    L4_2 = L4_2.Wait
    L5_2 = L1_1
    L4_2(L5_2)
  end
end
L2_1(L3_1)
