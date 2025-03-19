# frozen_string_literal: true

# This module provides feedback based on the guess
module FeedbackMethod
  # This method provides feed back based on the guess
  def feedback(guess, winning_combination)
    feedback = []
    # BLACK means Correct, White means partially correct
    guess.each_with_index do |color, index|
      feedback << if winning_combination.include?(color)
                    winning_combination[index] == color ? 'BLACK' : 'WHITE'
                  else
                    'EMPTY' # Incorrect
                  end
    end
    feedback.shuffle
  end
end
