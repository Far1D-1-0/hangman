defmodule Hangman do
  def score_guess({secret, correct, wrong, 0}, _guess) do
    {secret, correct, wrong, 0}
  end
  def score_guess({secret, correct, wrong, turns}, guess) do
    score_guess_helper(String.contains?(secret, guess), {secret, correct, wrong, turns}, guess)
  end

  def score_guess_helper(true, {secret, correct, wrong, turns}, guess) do
    if !String.contains?(correct, guess) do
      {secret, correct <> guess, wrong, turns}
    else
      {secret, correct, wrong, turns}
    end
  end

  def score_guess_helper(false, {secret, correct, wrong, turns}, guess) do
    if !String.contains?(wrong, guess) do
      {secret, correct, wrong <> guess, turns - 1}
    else
      {secret, correct, wrong, turns}
    end
  end

  def format_feedback({secret, correct, _wrong, _turns}) do
    String.codepoints(secret)
    |> MapSet.new()
    |> MapSet.difference(String.codepoints(correct) |> MapSet.new())
    |> Enum.reduce(secret, fn x, acc -> String.replace(acc, x, "-") end)
  end

end
