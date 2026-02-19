module Rake
  class Task
    attr_accessor :arg_names
    @@tasks = {}

    def initialize(name, dependencies, args_names, action)
      @name = name.to_s
      @dependencies = Array(dependencies).map(&:to_s)
      @arg_names = Array(args_names)
      @action = action
      @already_ran = false
    end

    def self.tasks
      @@tasks
    end

    def self.define_task(*args, &block)
      if args[0].is_a?(Hash)
        hash = args[0]
        name = hash.keys[0]
        deps = hash.values[0]
        args_names = []
      else
        name = args[0]

        if args[1].is_a?(Hash)
          args_names = args[1].keys[0]
          deps = args[1].values[0]
        else
          args_names = args[1] || []
          deps = []
        end
      end

      @@tasks[name.to_s] = new(name, deps, args_names, block)
    end

    def invoke(task_args = {})
      return if @already_ran

      @already_ran = true

      @dependencies.each do |dependency_name|
        dependency_task = self.class.tasks[dependency_name]
        dependency_task.invoke if dependency_task
      end
      execute(task_args)
    end

    def execute(task_args)
      @action.call(self, task_args)
    end
  end
end