class Rule
  attr_reader :name, :rule, :dependency_names

  def initialize(name, rule, store, dependency_names, lambda)
    @name = name
    @rule = rule
    @store = store
    @dependency_names = dependency_names
    @lambda = lambda
  end

  def dependencies = @dependency_names.collect { |name| @store[name] }
  def resolvable? = dependencies.all?

  def execute
    return unless resolvable?

    result = @lambda.call(*dependencies)

    puts "   --> [#{name}] #{rule} --> #{dependencies.join(', ')} --> #{result}"

    result
  end
end
