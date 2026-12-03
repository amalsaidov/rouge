# -*- coding: utf-8 -*- #
# frozen_string_literal: true

describe Rouge::Lexers::Stan do
  let(:subject) { Rouge::Lexers::Stan.new }

  describe 'guessing' do
    include Support::Guessing

    it 'guesses by filename' do
      assert_guess :filename => 'foo.stan'
      assert_guess :filename => 'foo.stanfunctions'
    end
  end

  describe 'lexing' do
    include Support::Lexing

    it 'lexes string literals' do
      assert_tokens_equal 'print("a b");',
        ['Name.Function', 'print'], ['Punctuation', '('], ['Literal.String', '"a b"'],
        ['Punctuation', ');']
    end

    it 'does not raise on an unterminated string' do
      assert_no_errors "print(\"abc\nx"
    end
  end
end
