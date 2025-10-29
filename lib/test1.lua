require"busted.runner"()
-- local roguelike=require"roguelike"
local rng=require"lib.rng"

describe("Roguelike Internals", function()
	describe("RNG", function()
		it("Generates three different numbers", function()
			local rng1=rng.new()

			local first, second, third=rng1:next(), rng1:next(), rng1:next()

			assert.are_not_same(first, second, third)
		end)

		it("Generation is reproducable", function()
			local rng1=rng.new()
			local rng2=rng.new()

			for _=1,30 do
				local a, b = rng1:next(), rng2:next()
				assert.are_same(a, b)
			end
		end)
	end)

	describe("Item selection", function()
		local items=require"lib.items"
		before_each(function ()
			items=require"lib.items"
		end)

		it("Wraps bounds correctly", function()
			assert.is_not_nil(items:from_idx(items:get_unblocked_item(-1987)))
			assert.is_not_nil(items:from_idx(items:get_unblocked_item(-200)))
			assert.is_not_nil(items:from_idx(items:get_unblocked_item(301)))
			assert.is_not_nil(items:from_idx(items:get_unblocked_item(1987)))
			assert.are_equal("Matchstick", items:from_idx(items:get_unblocked_item(1)).name)
			assert.are_equal("Cum Chalice", items:from_idx(items:get_unblocked_item(2)).name)
		end)

		it("Has no duplicate items assigned to different indexes", function()
			local fetched={}

			for i=1,items:count() do
				table.insert(fetched, items:from_idx(i))
			end

			assert.unique(fetched)
		end)

		it("Prevents blocked items from being selected", function()
			local i1 = items:get_unblocked_item(1,true)
			local i2 = items:get_unblocked_item(1,true)
			local i3 = items:get_unblocked_item(1,true)
			local i4 = items:get_unblocked_item(1,true)

			assert.are_not_same(i1, i2, i3, i4)
		end)
	end)
end)