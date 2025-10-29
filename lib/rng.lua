local assert=require"luassert"

-- Random number generation. Allow multiple RNG objects for different calcs
local rng={}

function rng.new(seed)
	local newRng={_seed=seed or 0}
	function newRng:next()
		assert.is_not_nil(self._seed)

		math.randomseed(self._seed)
		self._seed=math.random(2^30)

		return self._seed
	end

	return newRng
end

return rng