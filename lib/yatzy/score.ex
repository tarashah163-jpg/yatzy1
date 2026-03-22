defmodule Yatzy.Score do
  @spec calc(Yatzy.slot(), Yatzy.dice()) :: non_neg_integer() | :invalid_slot 
  
 def calc(slot, dice) do
  
  cond do
    not Yatzy.legal_slot(slot) -> 
      :invalid_slot
      
    not Yatzy.legal_roll(dice) -> 
      :invalid_dice
      
    true -> 
      
      calc_2(slot, dice)
  end
end
  
    
  
  
  def calc_2(:one_pair, dice) do
    sort(dice) |> one_pair()
  end
   
  def calc_2(:two_pair, dice) do
    sort(dice) |> two_pair()
   end
  def calc_2(:three_of_a_kind, dice) do
    sort(dice) |> three_of_a_kind()
  end
  def calc_2(:four_of_a_kind, dice) do
    sort(dice) |> four_of_a_kind()
  end
 def calc_2(:small_straight, dice) do
    sort(dice) |> small_straight()
  end
   def calc_2(:large_straight, dice) do
    sort(dice) |> large_straight()
  end
  def calc_2(:full_house, dice) do
    sort(dice) |> full_house()
  end
 def calc_2(:chance, dice) do
    sort(dice) |> chance()
  end
 def calc_2(:yatzy, dice) do
    sort(dice) |> yatzy()
  end
  
 def calc_2(slot, dice) do
   if Yatzy.is_upper(slot) do
     upper(slot, dice)
   else
     :invalid_slot
   end
 end

   
  
  



  
  def one_pair([x,x,_,_,_]) do
    2*x
  end
  def one_pair([_,x,x,_,_]) do
    2*x
  end
  def one_pair([_,_,x,x,_]) do
    2*x
  end
  def one_pair([_,_,_,x,x]) do
    2*x
  end
  def one_pair(_) do
    0
  end

  def two_pair([x,x,y,y,_]) when x != y do
    2*x+2*y
  end
   def two_pair([_,x,x,y,y,]) when x != y do 
    2*x+2*y
  end
   def two_pair([x,x,_,y,y]) when x != y do 
    2*x+2*y
  end
  def two_pair(_) do
    0
  end
  

  def three_of_a_kind([x,x,x,_,_]) do
    3*x
  end
   def three_of_a_kind([_,x,x,x,_]) do
    3*x
  end
  def three_of_a_kind([_,_,x,x,x]) do
    3*x
  end
   def three_of_a_kind(_) do
    0
  end

  def four_of_a_kind([x,x,x,x,_]) do
    4*x
  end
  def four_of_a_kind([_,x,x,x,x]) do
    4*x
  end
   def four_of_a_kind(_) do
    0
  end
  
  def small_straight([5,4,3,2,1]) do
    15
  end
  def small_straight(_) do
    0
  end
  
  def large_straight([6,5,4,3,2]) do
    20
  end
  def large_straight(_) do
    0
  end

   def full_house([x,x,y,y,y]) when x != y do
    2*x+3*y
  end
   def full_house([x,x,x,y,y,]) when x != y do
    3*x+2*y
  end
  def full_house(_) do
    0
  end

  def chance([x,y,z,a,b]) do
    x+y+z+a+b
  end

    def yatzy([x,x,x,x,x]) do
    50
  end
    def yatzy(_) do
    0
  end

  def upper(slot, dice) do
      dots= Yatzy.upper_to_number(slot)
     Enum.count(dice, fn x -> dots==x end) *dots 
     
   end
 
  
  def sort(dice) do 
    dice |> Enum.sort(:desc) 
  end
end