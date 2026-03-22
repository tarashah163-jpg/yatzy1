

defmodule MyTest.Sheet do
  use ExUnit.Case, async: true

  test "fill invalid_slot" do
    sheet=Yatzy.Sheet.new()
    assert Yatzy.Sheet.fill(:two_tara, [1,2,3,4,5], sheet)==:invalid_slot
  end
 test "fill simple" do
   sheet=Yatzy.Sheet.new()
  {:ok, sheet} =Yatzy.Sheet.fill(:one_pair, [2,4,5,3,3], sheet)
   assert Yatzy.Sheet.get(:one_pair, sheet) == {:filled, 6}
 end
  test "fill already_filled" do
   sheet=Yatzy.Sheet.new()
  {:ok, sheet} =Yatzy.Sheet.fill(:one_pair, [2,4,5,3,3], sheet)
   assert Yatzy.Sheet.fill(:one_pair,[1,6,6,5,4], sheet) == :already_filled
 end
  
  test "get empty slot" do
    sheet = Yatzy.Sheet.new()
    assert Yatzy.Sheet.get(:ones, sheet) == :empty
  end

 test "get simple" do
   sheet = Yatzy.Sheet.new()
   {:ok,sheet} =Yatzy.Sheet.fill(:one_pair,[2,3,3,4,4], sheet)
   assert Yatzy.Sheet.get(:one_pair,sheet)== {:filled, 8}
 end

   test "upper_total calculation" do
     sheet=Yatzy.Sheet.new()
     {:ok,sheet} =Yatzy.Sheet.fill(:twos,[2,2,2,4,5],sheet)
     {:ok,sheet} =Yatzy.Sheet.fill(:threes,[3,3,3,3,5],sheet)
    assert Yatzy.Sheet.upper_total(sheet) == 18
  end

 test "upper_total above 50 calculation" do
     sheet=Yatzy.Sheet.new()
     {:ok,sheet} =Yatzy.Sheet.fill(:fours,[4,4,4,5,5],sheet)
     {:ok,sheet} =Yatzy.Sheet.fill(:threes,[3,3,4,4,3],sheet)
     {:ok,sheet} =Yatzy.Sheet.fill(:sixes,[6,6,6,5,2],sheet)
     {:ok,sheet} =Yatzy.Sheet.fill(:fives,[5,5,3,3,5],sheet)
      {:ok,sheet} =Yatzy.Sheet.fill(:ones,[1,1,1,5,5],sheet)
     {:ok,sheet} =Yatzy.Sheet.fill(:twos,[2,2,2,4,3],sheet)
    assert Yatzy.Sheet.upper_total(sheet) == 63
  end

  test "no_bonus" do
     sheet=Yatzy.Sheet.new()
     {:ok,sheet} =Yatzy.Sheet.fill(:twos,[2,2,2,4,5],sheet)
     {:ok,sheet} =Yatzy.Sheet.fill(:threes,[3,3,3,3,5],sheet)
    assert Yatzy.Sheet.bonus(sheet) == 0
  end

  test "bonus" do
      sheet=Yatzy.Sheet.new()
     {:ok,sheet} =Yatzy.Sheet.fill(:fours,[4,4,4,4,5],sheet)
     {:ok,sheet} =Yatzy.Sheet.fill(:threes,[3,3,3,3,3],sheet)
     {:ok,sheet} =Yatzy.Sheet.fill(:sixes,[6,6,6,6,2],sheet)
     {:ok,sheet} =Yatzy.Sheet.fill(:fives,[5,5,3,3,5],sheet)
    assert Yatzy.Sheet.bonus(sheet) == 50
  end

  test "lower_total_calculation" do
   sheet = Yatzy.Sheet.new()
   {:ok,sheet} =Yatzy.Sheet.fill(:one_pair,[2,3,3,4,4], sheet)
   {:ok,sheet} =Yatzy.Sheet.fill(:chance,[6,3,5,4,4], sheet) 
   assert Yatzy.Sheet.lower_total(sheet)==  30 
  end

  test "total" do
      sheet = Yatzy.Sheet.new()
   {:ok,sheet} =Yatzy.Sheet.fill(:one_pair,[2,3,3,4,4], sheet)
   {:ok,sheet} =Yatzy.Sheet.fill(:chance,[6,3,5,4,4], sheet) 
   {:ok,sheet} =Yatzy.Sheet.fill(:fours,[4,4,4,5,5],sheet)
    {:ok,sheet} =Yatzy.Sheet.fill(:threes,[3,3,4,4,3],sheet)
    {:ok,sheet} =Yatzy.Sheet.fill(:sixes,[6,6,6,5,2],sheet)
    {:ok,sheet} =Yatzy.Sheet.fill(:fives,[5,5,3,3,5],sheet)
    {:ok,sheet} =Yatzy.Sheet.fill(:ones,[1,1,1,5,5],sheet)
    {:ok,sheet} =Yatzy.Sheet.fill(:twos,[2,2,2,4,3],sheet)
    assert Yatzy.Sheet.total(sheet)==  143 

  end

    
 

end




