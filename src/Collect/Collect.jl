
module Collect

pusha(x) = [ x ]
pusha( a, x ) = begin
        push!( a, x )
        return a
end


pusha(x::AbstractArray) = begin
        x1 = identity.(x)  # broadcast identity will tighten up array of element type Any, also copies
        x2 = reshape( x1, size(x1)..., 1 )
        return x2
end
pusha( v::AbstractArray, x ) = begin
     #   @assert x isa eltype(v) # is this the best way to express the check on type?
     @show v x eltype(v) eltype(x)
        v1 = reshape( append!( reshape(v,:), x ), size(v)[1:end-1]..., : )
        @show v1

        return v1
end


pusha(x::Tuple) = begin
        x2 = Tuple( pusha.( x ) )
        return x2
end
pusha(a::Tuple, x::Tuple) = begin
        x2 = Tuple( pusha.( a, x ) )
        return x2
end


pusha(x::NamedTuple) = begin
        x2 = NamedTuple{ keys(x) }( pusha.( values(x) ) )
        return x2
end
pusha(a::NamedTuple, x::NamedTuple) = begin
        @assert keys(a) == keys(x)
        x2 = NamedTuple{ keys(x) }( pusha.( values(a), values(x) ) )
        return x2
end


function collect( iter )
        r = iterate( iter )
        if r === nothing
                return nothing
        end
        v,state = r
        a = pusha( v )

        next = iterate(iter, state)
        while next !== nothing
                (i, state) = next
                # body
                a = pusha( a, i )
                next = iterate(iter, state)
        end

        return a
end


end # module Collect