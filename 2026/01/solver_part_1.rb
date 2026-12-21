class SolverPart1
  private attr_reader :left, :right

  def initialize(file:)
    process_input(file:)
  end

  def solve(log_result: true, log_details: false)
    most_common = @input.tally.sort_by { |number, count| count }.reverse[0..2]
    pp("most common numbers: #{most_common}") if log_details
    multiplied = most_common[0][0][0] * most_common[1][0][0] * most_common[2][0][0]
    pp("multiplied: #{multiplied}") if log_result
    multiplied
  end

  private

  def process_input(file:)
    @input = File.read(file).split("\n").map { |line| line.split(/\s+/).compact.map(&:to_i) }
  end
end
