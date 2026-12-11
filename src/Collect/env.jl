
# Not doing this the normal Julia way.

# Directly add path to the Julia LOAD_PATH if not already present
function add_to_Julia_path( p )
	if p ∉ LOAD_PATH
		push!( LOAD_PATH, p )
	end
end

add_to_Julia_path( "." )
