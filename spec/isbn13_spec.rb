# frozen_string_literal: true

require_relative "../lib/isbn13"

RSpec.describe ISBN13 do
  describe "#complete" do
    it "completes different inputs using the same instance" do
      isbn = described_class.new

      expect(isbn.complete("978014300723")).to eq("9780143007234")
      expect(isbn.complete("978030640614")).to eq("9780306406140")
    end

    {
      "978014300723" => "9780143007234",
      "978030640615" => "9780306406157",
      "978030640614" => "9780306406140",
      "000000000001" => "0000000000017",
      "000000000000" => "0000000000000"
    }.each do |input, expected|
      it "completes #{input} as #{expected}" do
        expect(described_class.new.complete(input)).to eq(expected)
      end
    end

    it "does not modify the input" do
      input = "978014300723".freeze

      expect { described_class.new.complete(input) }.not_to change { input }
    end

    [
      nil,
      978014300723,
      978014300723.0,
      [],
      {},
      "",
      "97801430072",
      "9780143007234",
      "97801430072X",
      "978-14300723",
      " 978014300723",
      "978014300723 ",
      "978014300723\n",
      "978014\n300723",
      "９７８０１４３００７２３"
    ].each do |input|
      it "rejects #{input.inspect}" do
        expect { described_class.new.complete(input) }
          .to raise_error(ArgumentError, /exactly 12 ASCII digits/)
      end
    end
  end
end
