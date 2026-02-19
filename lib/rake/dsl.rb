module Rake
  module Dsl
    def task(*args, &block)
      Task.define_task(*args, &block)
    end
  end
end

include Rake::Dsl
