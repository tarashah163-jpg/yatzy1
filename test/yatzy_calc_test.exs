

defmodule MyTest do
  use ExUnit.Case, async: true

  test "two_pair" do
    assert Yatzy.Score.calc(:two_pair, [2,3,2,4,3]) == 10
    assert Yatzy.Score.calc(:two_pair, [3,3,2,4,3]) == 0
    assert Yatzy.Score.calc(:two_pair, [3,3,2,3,3]) == 0
    assert Yatzy.Score.calc(:two_pair, [3,1,5,5,1]) == 12
    assert Yatzy.Score.calc(:two_pair, [1,1,5,5,1]) == 12
  end
  
  test "three_of_a_kind" do
    assert Yatzy.Score.calc(:three_of_a_kind, [12,12,12,2,3]) == :invalid_dice
    assert Yatzy.Score.calc(:three_of_a_kind, [2,2,2,3,3]) == 6
    assert Yatzy.Score.calc(:three_of_a_kind, [2,2,5,3,3]) == 0
  end
  
   test "upper" do
    assert Yatzy.Score.calc(:ones, [2,2,2,2,3]) == 0
    assert Yatzy.Score.calc(:ones, [1,2,1,1,3]) == 3
    assert Yatzy.Score.calc(:twos, [1,2,1,1,3]) == 2
    assert Yatzy.Score.calc(:threes, [3,2,1,1,3]) == 6
    assert Yatzy.Score.calc(:twos, [2,2,2,2,2]) == 10
    assert Yatzy.Score.calc(:threes, [1,2,1,1,3]) == 3
    end
  
  test "one_pair" do
    assert Yatzy.Score.calc(:one_pair, [1,3,2,4,3]) == 6
    assert Yatzy.Score.calc(:one_pair, [4,4,2,4,3]) == 8
    assert Yatzy.Score.calc(:one_pair, [3,3,2,3,3]) == 6
    assert Yatzy.Score.calc(:one_pair, [3,1,5,5,1]) == 10
    assert Yatzy.Score.calc(:one_pair, [5,4,2,3,1]) == 0
  end 
  
test "four_of_a_kind" do
    assert Yatzy.Score.calc(:four_of_a_kind, [3,3,3,3,3]) == 12
    assert Yatzy.Score.calc(:four_of_a_kind, [2,2,2,3,3]) == 0
     assert Yatzy.Score.calc(:four_of_a_kind, [2,2,5,3,3]) == 0
  end
  
  test "full_house" do
    assert Yatzy.Score.calc(:full_houses, [100000,100000,100000,10000,10000]) == :invalid_slot
    assert Yatzy.Score.calc(:full_house, [1,3,3,3,1]) == 11
    assert Yatzy.Score.calc(:full_house, [1,1,1,1,3]) == 0
    assert Yatzy.Score.calc(:full_house, [1,1,1,3,3]) == 9
    end
  
  test "chance" do
    assert Yatzy.Score.calc(:chance, [6,3,3,3,3]) == 18
    assert Yatzy.Score.calc(:chance, [7,3,3,3,3]) == :invalid_dice
    assert Yatzy.Score.calc(:chance, [15,3,3,3,3]) == :invalid_dice
  end
  
  test "yatzy" do
    assert Yatzy.Score.calc(:yatzy, [3,3,3,3,3]) == 50
    assert Yatzy.Score.calc(:yatzy, [7,3,3,3,3]) == :invalid_dice
    assert Yatzy.Score.calc(:yatzy, [15,15,15,15,15]) == :invalid_dice
   assert Yatzy.Score.calc(:yatzy, [0,0,0,0,0]) == :invalid_dice
 end
  
test "small_straight" do
    assert Yatzy.Score.calc(:small_straight, [6,5,3,2,4]) == 0
    assert Yatzy.Score.calc(:small_straight, [3,3,3,3,3]) == 0
    assert Yatzy.Score.calc(:small_straight, [2,3,1,5,4]) == 15
  end
  
 test "large_straight" do
    assert Yatzy.Score.calc(:large_straight, [6,4,3,2,6]) == 0
    assert Yatzy.Score.calc(:large_straight, [2,3,5,6,4,]) == 20
    assert Yatzy.Score.calc(:large_straight, [1,2,3,5,6]) == 0
   assert Yatzy.Score.calc(:large_straight, [0,0,0,0,0]) == :invalid_dice
 end
end

