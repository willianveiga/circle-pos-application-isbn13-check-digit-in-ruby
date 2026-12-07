# frozen_string_literal: true

class ISBN13
  def complete(input)
    validate!(input)
    "#{input}#{check_digit(input)}"
  end

  private

  def validate!(input)
    unless input.is_a?(String) && /\A[0-9]{12}\z/.match?(input)
      raise ArgumentError, "ISBN-13 input must be a string containing exactly 12 ASCII digits"
    end
  end

  def check_digit(input)
    digit = 10 - (weighted_sum(input) % 10)
    digit == 10 ? 0 : digit
  end

  def weighted_sum(input)
    input.each_char.with_index.sum do |digit, index|
      digit.to_i * (index.even? ? 1 : 3)
    end
  end
end
