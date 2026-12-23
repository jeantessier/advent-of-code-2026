require './helpers'

describe Helpers do
  let(:seed) { 'abcde' }

  describe :quadratic_formula do
    subject { Helpers.quadratic_formula a, b, c }

    context "when the formula has two roots" do
      let(:a) { 1 }
      let(:b) { 0 }
      let(:c) { -1 }

      it { is_expected.to eq [-1.0, 1.0] }
    end

    context "when the formula has only one root" do
      let(:a) { 1 }
      let(:b) { 0 }
      let(:c) { 0 }

      it { is_expected.to eq [0] }
    end

    context "when the formula has no roots" do
      let(:a) { 1 }
      let(:b) { 0 }
      let(:c) { 1 }

      it { is_expected.to eq [] }
    end
  end

  describe :pos_to_generation do
    subject { Helpers.pos_to_generation pos, seed.size }

    [
      [ 1..5, 0 ],
      [ 6..6, 1 ],
      [ 7..8, 2 ],
      [ 9..11, 3 ],
      [ 12..15, 4 ],
      [ 16..20, 5 ],
      [ 21..26, 6 ],
      [ 27..27, 7 ],
    ].each do |pos_range, expected_generation|
      describe "when the input is in #{pos_range}" do
        pos_range.each do |pos_input|
          describe "when pos is #{pos_input}" do
            let(:pos) { pos_input }
            it { is_expected.to eq expected_generation }
          end
        end
      end
    end
  end

  describe :generation_stats do
    subject { Helpers.generation_stats gen, seed.size }

    [
      [ 1, 6..6 ],
      [ 2, 7..8 ],
      [ 3, 9..11 ],
      [ 4, 12..15 ],
      [ 5, 16..20 ],
      [ 6, 21..26 ],
    ].each do |generation, expected_stats|
      describe "for generation #{generation}" do
        let(:gen) { generation }
        it { is_expected.to eq expected_stats }
      end
    end
  end

  describe :character_at_pos do
    subject { Helpers.character_at_pos pos, seed }

    [
      [ 1, 'a' ],
      [ 2, 'b' ],
      [ 3, 'c' ],
      [ 4, 'd' ],
      [ 5, 'e' ],
      [ 6, 'a' ],
      [ 7, 'c' ],
      [ 8, 'b' ],
      [ 9, 'e' ],
      [ 10, 'd' ],
      [ 11, 'c' ],
      [ 12, 'c' ],
      [ 13, 'a' ],
      [ 14, 'e' ],
      [ 15, 'd' ],
      [ 16, 'e' ],
      [ 17, 'b' ],
      [ 18, 'c' ],
      [ 19, 'a' ],
      [ 20, 'e' ],
      [ 21, 'c' ],
      [ 22, 'd' ],
      [ 23, 'e' ],
      [ 24, 'b' ],
      [ 25, 'c' ],
      [ 26, 'a' ],
      [ 27, 'a' ],
      [ 28, 'c' ],
      [ 29, 'c' ],
      [ 30, 'd' ],
      [ 31, 'e' ],
      [ 32, 'b' ],
      [ 33, 'c' ],
    ].each do |pos_input, expected_character|
      describe "at pos #{pos_input}" do
        let(:pos) { pos_input }
        it { is_expected.to eq expected_character }
      end
    end
  end
end
