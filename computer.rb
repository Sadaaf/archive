# frozen_string_literal: true

require_relative 'utility/feedback'

# Computer class will be responsible for generating a random guess
class Computer
  attr_reader :guess
  attr_writer :winning_combination

  # Computer will start by guessing randomly 4 colors
  def initialize
    @guess = pick_random_color
    @previous_guess = nil
    @winning_combination = nil
  end

  include FeedbackMethod

  # Computer will guess based on feedback from the previous guess
  def make_guess
    @previous_guess = @guess.clone
    feedback(@guess, @winning_combination).each_with_index do |color, index|
      case color
      when 'BLACK'
        @guess[index] = @previous_guess.sample
      when 'WHITE'
        @guess[index] = (PLAYABLE_COLORS - [@previous_guess[index]]).sample
      when 'EMPTY'
        @guess[index] = randomize_colors
      end
    end
    @guess.shuffle
  end
end
