defmodule Yatzy do
  @type upper() :: :ones | :twos | :threes | :fours | :fives | :sixes
  @type lower() :: :one_pair | :two_pair | :three_of_a_kind | :four_of_a_kind |
    :small_straight | :large_straight | :full_house | :chance |:yatzy
  @type slot() :: upper() | lower()
  @type slot_type() :: :upper | :lower
  @type dice() :: [1..6]
  
  @upper_values %{ones: 1, twos: 2, threes: 3, fours: 4, fives: 5, sixes: 6}
  @spec slot_type(slot()) :: slot_type() | :invalid_slot
  def slot_type(slot) do
    case {is_upper(slot), is_lower(slot)} do
      {true, false} ->
        :upper;
      {false, true} ->
        :lower;
      _ ->
        :invalid_slot
    end
  end
  
  @spec legal_slot(atom()) :: boolean()
  def legal_slot(slot) do
    is_upper(slot) or is_lower(slot)
  end
  def is_upper(slot) do
    Map.has_key?(@upper_values, slot)
  end
  def is_lower(slot) do
    Enum.member?(lowers(), slot)
  end
  def uppers() do
    Map.keys(@upper_values)
  end
  def lowers() do
  [:one_pair, :two_pair, :three_of_a_kind, :four_of_a_kind, :small_straight, :large_straight,
  :full_house, :chance, :yatzy]
  end
  
  def upper_to_number(slot) do
  Map.fetch!(@upper_values, slot)
  end

  def legal_roll(dice) do
    Enum.all?(dice, fn die -> die in 1..6 end) and length(dice) == 5
  end
  
end