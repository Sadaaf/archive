class Player
  attr_accessor :guess

  def initialize
    @guess = []
  end

  def make_guess
    loop_number = 0
    @guess = []
    puts 'Enter your guess of 4 colors (colors separated by spaces):'
    gets.chomp.split(' ').each do |color|
      loop_number += 1
      @guess << color.downcase
      break if loop_number >= 4
    end
    @guess
  end
end
