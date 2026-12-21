require_relative 'solver_part_1'

class SolverPart2 < SolverPart1
  def solve(log_result: true, log_details: false)
    least_common = @input.tally.sort_by { |number, count| count }[0..2]
    pp("least common numbers: #{least_common}") if log_details
    multiplied = least_common[0][0][0] * least_common[1][0][0] * least_common[2][0][0]
    pp("multiplied: #{multiplied}") if log_result
    multiplied
  end
end
