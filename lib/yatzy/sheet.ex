defmodule Yatzy.Sheet do
  @type t() :: map()
  @spec new() :: t()
  @spec fill(Yatzy.slot(), Yatzy.roll(), t()) ::
          {:ok, t()}
          | :already_filled
          | :invalid_slot
  @spec get(Yatzy.slot(), t()) ::
          {:filled, non_neg_integer()}
          | :invalid_slot
          | :empty
  @spec upper_total(t()) :: non_neg_integer()
  @spec bonus(t()) :: 0 | 50
  @spec lower_total(t()) :: non_neg_integer()
  @spec total(t()) :: non_neg_integer()

  def new() do
    %{}
  end

  def fill(slot, dice, t) do
    if Map.has_key?(t, slot) do
      :already_filled
    else
      if Yatzy.legal_slot(slot) do
        {:ok, Map.put(t, slot, Yatzy.Score.calc(slot, dice))}
      else
        :invalid_slot
      end
    end
  end

  def get(slot, sheet) do
    case Map.fetch(sheet, slot) do
      {:ok, value} -> {:filled, value}
      :error -> :empty
    end
  end

  def upper_total(sheet) do
  upper_keys = Yatzy.uppers()
  upper_scores = Map.take(sheet, upper_keys)
  Map.values(upper_scores) |> Enum.sum()
end

   def lower_total(sheet) do
  lower_keys = Yatzy.lowers()
  lower_scores = Map.take(sheet, lower_keys)
  Map.values(lower_scores) |> Enum.sum()
end
  
  def bonus(sheet) do
    if upper_total(sheet) >= 63 do
    50
  else
    0
  end
  end
  
 def total(sheet) do
    upper_total(sheet) + bonus(sheet) + lower_total(sheet)
  end
end