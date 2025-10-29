local items={}

-- All items (offload sometime)
local _allItems={}
table.insert(_allItems, {
	name="Matchstick"
})
table.insert(_allItems, {
	name="Cum Chalice"
})
items._allItems=_allItems

-- Block
items._blocked={}


-- Get
local function wrap_item_index(idx)
	return (idx-1)%#items._allItems+1
end

function items:count()
	return #self._allItems
end

function items:from_idx(idx)
	return self._allItems[idx]
end

-- Get free
function items:get_unblocked_item(rng, block)
	while true do
		local item_id=wrap_item_index(rng)
		local blocked=false
		for blocked_item,_ in pairs(self._blocked) do
			if blocked_item==item_id then
				blocked=true
				break
			end
		end

		if not blocked then
			if block then
				self:block(item_id)         
			end

			return item_id
		end
	end
end

function items:block(idx)
	self._blocked[idx]=true
end

function items:unblock(idx)
	self._blocked[idx]=nil
end

return items