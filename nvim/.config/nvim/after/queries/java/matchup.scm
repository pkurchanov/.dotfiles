(class_body
  "{" @open.class
  "}" @close.class) @scope.class

(block
  "{" @open.block
  "}" @close.block) @scope.block

(switch_block
  "{" @open.switch
  "}" @close.switch) @scope.switch

(array_initializer
  "{" @open.array
  "}" @close.array) @scope.array

(if_statement
  "if" @open.if
  "else"? @mid.if.1) @scope.if

(try_statement
  "try" @open.try) @scope.try

(try_with_resources_statement
  "try" @open.try) @scope.try

(catch_clause
  "catch" @mid.try.1)

(finally_clause
  "finally" @mid.try.2)

(for_statement
  "for" @open.loop) @scope.loop

(enhanced_for_statement
  "for" @open.loop) @scope.loop

(while_statement
  "while" @open.loop) @scope.loop

(do_statement
  "do" @open.loop
  "while" @close.loop) @scope.loop

(break_statement
  "break" @mid.loop.1)

(continue_statement
  "continue" @mid.loop.2)
